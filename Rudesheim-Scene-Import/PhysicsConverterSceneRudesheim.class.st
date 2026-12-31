Class {
	#name : 'PhysicsConverterSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'convention'
	],
	#category : 'Rudesheim-Scene-Import-Convert',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Convert'
}

{ #category : 'defaults' }
PhysicsConverterSceneRudesheim >> defaultConvention [
	^ self error: 'convention is not set'.
]

{ #category : 'accessing' }
PhysicsConverterSceneRudesheim >> convention [
	^ convention ifNil: [ convention := self defaultConvention ].
]

{ #category : 'accessing' }
PhysicsConverterSceneRudesheim >> convention: aConventionSceneRudesheim [
	convention := aConventionSceneRudesheim.
]

{ #category : 'instance creation' }
PhysicsConverterSceneRudesheim class >> on: aConventionSceneRudesheim [
	^ self new
		convention: aConventionSceneRudesheim;
		yourself.
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> vectors: aSourceByteArray with: aChangeBlockClosure [
	|
		bytes
	|

	bytes := aSourceByteArray copy.
	0 to: bytes size // 12 - 1 do:
	[ :index |
		BytesSceneRudesheim
			floats:	bytes
			at:	index
			put:	(aChangeBlockClosure value: index value: (BytesSceneRudesheim floats: aSourceByteArray at: index size: 3)).
	].

	^ bytes.
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> points: aByteArray [
	^ self vectors: aByteArray with: [ :index :each | self convention conversion transformPoint: each ].
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> rotations: aByteArray [
	^ BytesSceneRudesheim bytesOfFloats:
	(
		(0 to: aByteArray size // 16 - 1) asArray flatCollect:
		[ :index |
			((QuaternionSceneRudesheim normalized: (BytesSceneRudesheim floats: aByteArray at: index size: 4))
				changedBy: self convention basis) asArray.
		]
	).
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> permuted: anArray [
	^ (self convention basis transformVector: anArray) abs.
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> sizes: aSizeByteArray shapes: aShapeByteArray [
	^ self vectors: aSizeByteArray with:
	[ :index :each |
		|
			size
		|

		size := each.
		1 = (aShapeByteArray at: index + 1) ifTrue: [ size := self permuted: each ].
		size * self convention unit.
	].
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> limitFrom: aLowerByteArray to: anUpperByteArray sign: aSignNumber scale: aScaleNumber [
	|
		lower
		upper
		basis
	|

	lower := aLowerByteArray copy.
	upper := anUpperByteArray copy.
	basis := self convention basis.
	0 to: lower size // 12 - 1 do:
	[ :index |
		#( 1 2 3 ) do:
		[ :row |
			#( 1 2 3 ) do:
			[ :column |
				|
					factor
					ends
				|

				factor := (basis atRow: row column: column) * aSignNumber.
				0 = factor
					ifFalse:
					[
						ends :=
						{
							factor * aScaleNumber * (aLowerByteArray float32AtOffset: index * 12 + (column - 1 * 4)).
							factor * aScaleNumber * (anUpperByteArray float32AtOffset: index * 12 + (column - 1 * 4)).
						}.
						factor < 0 ifTrue: [ ends := ends reversed ].
						lower float32AtOffset: index * 12 + (row - 1 * 4) put: ends first.
						upper float32AtOffset: index * 12 + (row - 1 * 4) put: ends second.
					].
			].
		].
	].

	^ { lower. upper }.
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> bodies: aBodiesPhysicsSceneRudesheim [
	^ aBodiesPhysicsSceneRudesheim copy
		sizes: (self sizes: aBodiesPhysicsSceneRudesheim sizes shapes: aBodiesPhysicsSceneRudesheim shapes);
		positions: (self points: aBodiesPhysicsSceneRudesheim positions);
		rotations: (self rotations: aBodiesPhysicsSceneRudesheim rotations);
		yourself.
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> joints: aJointsPhysicsSceneRudesheim [
	|
		joints
		translation
		rotation
		springs
	|

	joints := aJointsPhysicsSceneRudesheim.
	translation := self
		limitFrom: joints translationLower
		to: joints translationUpper
		sign: 1
		scale: self convention unit.
	rotation := self
		limitFrom: joints rotationLower
		to: joints rotationUpper
		sign: self convention basis determinant sign
		scale: 1.
	springs := [ :bytes | self vectors: bytes with: [ :index :each | self permuted: each ] ].

	^ joints copy
		positions: (self points: joints positions);
		rotations: (self rotations: joints rotations);
		translationLower: translation first;
		translationUpper: translation second;
		rotationLower: rotation first;
		rotationUpper: rotation second;
		translationSprings: (springs value: joints translationSprings);
		rotationSprings: (springs value: joints rotationSprings);
		yourself.
]

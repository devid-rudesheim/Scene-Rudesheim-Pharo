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
	^ self
		error:	'convention is not set'.
]

{ #category : 'accessing' }
PhysicsConverterSceneRudesheim >> convention [
	^ convention
		ifNil:
		[
			convention := self defaultConvention.
		].
]

{ #category : 'accessing' }
PhysicsConverterSceneRudesheim >> convention: aConventionSceneRudesheim [
	convention := aConventionSceneRudesheim.
]

{ #category : 'instance creation' }
PhysicsConverterSceneRudesheim class >> on: aConventionSceneRudesheim [
	^ self new
		convention:	aConventionSceneRudesheim;
		yourself.
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> vectors: aSourceByteArray
with: aChangeBlockClosure [
	|
		bytes
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.
	bytes := aSourceByteArray copy.

	0
		to:	bytes size // 12 - 1
		do:
		[ :index |
			bytesClass
				floats:	bytes
				at:	index
				put:
				(
					aChangeBlockClosure
						value:	index
						value:
						(
							bytesClass
								floats:	aSourceByteArray
								at:	index
								size:	3
						)
				).
		].

	^ bytes.
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> points: aByteArray [
	^ self
		vectors:	aByteArray
		with:
		[ :index :each |
			self convention conversion
				transformPoint:	each.
		].
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> mirrorSign [
	"-1 when the axes of the file change handedness"
	^ self convention basis determinant sign.
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> localCorrection [
	"Bodies and joints keep the local axes of the file, mirrored in depth when the basis mirrors.
	So sizes, limits and springs stay on their axes whatever the basis does to the world."
	|
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	^ sceneNamespace Quaternion
		rotationOf:
		(
			self convention basis
				composedWith:
				(
					sceneNamespace Affine
						scaleX:	1
						y:	1
						z:	self mirrorSign
				)
		).
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> rotations: aByteArray [
	|
		bytesClass
		quaternionClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.
	quaternionClass := sceneNamespace Quaternion.

	^ bytesClass
		bytesOfFloats:
		(
			(
				0
					to:	aByteArray size // 16 - 1
			) asArray
				flatCollect:
				[ :index |
					(
						(
							(
								quaternionClass
									normalized:
									(
										bytesClass
											floats:	aByteArray
											at:	index
											size:	4
									)
							)
								changedBy:	self convention basis
						) * self localCorrection
					) asArray.
				]
		).
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> vectors: aByteArray
times: aNumber [
	^ self
		vectors:	aByteArray
		with:
		[ :index :each |
			each * aNumber.
		].
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> limitFrom: aLowerByteArray
to: anUpperByteArray
factors: aFactorArray [
	|
		lower
		upper
	|

	lower := aLowerByteArray copy.
	upper := anUpperByteArray copy.

	0
		to:	lower size // 4 - 1
		do:
		[ :index |
			|
				factor
				ends
			|

			factor :=
				aFactorArray
					at:	index \\ 3 + 1.

			ends :=
			{
				factor *
				(
					aLowerByteArray
						float32AtOffset:	index * 4
				).
				factor *
				(
					anUpperByteArray
						float32AtOffset:	index * 4
				)
			}.

			factor < 0
				ifTrue:
				[
					ends := ends reversed.
				].

			lower
				float32AtOffset:	index * 4
				put:	ends first.

			upper
				float32AtOffset:	index * 4
				put:	ends second.
		].

	^
	{
		lower.
		upper
	}.
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> bodies: aBodiesPhysicsSceneRudesheim [
	^ aBodiesPhysicsSceneRudesheim copy
		sizes:
		(
			self
				vectors:	aBodiesPhysicsSceneRudesheim sizes
				times:	self convention unit
		);
		positions:
		(
			self
				points:	aBodiesPhysicsSceneRudesheim positions
		);
		rotations:
		(
			self
				rotations:	aBodiesPhysicsSceneRudesheim rotations
		);
		yourself.
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> joints: aJointsPhysicsSceneRudesheim [
	|
		joints
		unit
		sign
		translation
		rotation
	|

	joints := aJointsPhysicsSceneRudesheim.
	unit := self convention unit.
	sign := self mirrorSign.

	translation :=
		self
			limitFrom:	joints translationLower
			to:	joints translationUpper
			factors:
			{
				unit.
				unit.
				( sign * unit )
			}.

	rotation :=
		self
			limitFrom:	joints rotationLower
			to:	joints rotationUpper
			factors:
			{
				sign.
				sign.
				1
			}.

	^ joints copy
		positions:
		(
			self
				points:	joints positions
		);
		rotations:
		(
			self
				rotations:	joints rotations
		);
		translationLower:	translation first;
		translationUpper:	translation second;
		rotationLower:	rotation first;
		rotationUpper:	rotation second;
		yourself.
]

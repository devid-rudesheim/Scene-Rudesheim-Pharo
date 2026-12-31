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

{ #category : 'instance creation' }
PhysicsConverterSceneRudesheim class >> on: aConventionSceneRudesheim [
	^ self new
		setConvention:	aConventionSceneRudesheim;
		yourself.
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> vectors: aSourceByteArray
with: aChangeBlockClosure [
	|
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.

	^ bytesClass
		bytesOfFloats:
		(
			(
				bytesClass
					vectorsOf:	aSourceByteArray
					size:	3
			)
				flatCollect:	aChangeBlockClosure
		).
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> points: aByteArray [
	^ self
		vectors:	aByteArray
		with:
		[ :each |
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
				bytesClass
					vectorsOf:	aByteArray
					size:	4
			)
				flatCollect:
				[ :each |
					(
						(
							(
								quaternionClass
									normalized:	each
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
		[ :each |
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
		ends
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.

	lower :=
		bytesClass
			floatsOf:	aLowerByteArray.

	upper :=
		bytesClass
			floatsOf:	anUpperByteArray.

	ends :=
	(
		1
			to:	lower size
	) asArray
		collect:
		[ :index |
			|
				factor
				pair
			|

			factor :=
				aFactorArray
					at:	( index - 1 ) \\ 3 + 1.

			pair :=
			{
				factor *
				(
					lower
						at:	index
				).
				factor *
				(
					upper
						at:	index
				)
			}.

			factor < 0
				ifTrue:
				[
					pair := pair reversed.
				].

			pair.
		].

	^
	{
		bytesClass
			bytesOfFloats:
			(
				ends
					collect:
					[ :each |
						each first.
					]
			).
		bytesClass
			bytesOfFloats:
			(
				ends
					collect:
					[ :each |
						each second.
					]
			)
	}.
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> bodies: aBodiesPhysicsSceneRudesheim [
	^ aBodiesPhysicsSceneRudesheim copy
		setConvertedBy:	self;
		yourself.
]

{ #category : 'converting' }
PhysicsConverterSceneRudesheim >> joints: aJointsPhysicsSceneRudesheim [
	^ aJointsPhysicsSceneRudesheim copy
		setConvertedBy:	self;
		yourself.
]

{ #category : 'initialization' }
PhysicsConverterSceneRudesheim >> setConvention: aConventionSceneRudesheim [
	convention := aConventionSceneRudesheim.
]

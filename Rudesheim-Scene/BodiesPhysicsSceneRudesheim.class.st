"
Rigid bodies as one ByteArray per attribute. rotations: quaternion float32 x 4.
"
Class {
	#name : 'BodiesPhysicsSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'names',
		'bones',
		'groups',
		'masks',
		'shapes',
		'sizes',
		'positions',
		'rotations',
		'masses',
		'linearDampings',
		'angularDampings',
		'restitutions',
		'frictions',
		'modes'
	],
	#category : 'Rudesheim-Scene-Assets',
	#package : 'Rudesheim-Scene',
	#tag : 'Assets'
}

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultNames [
	^ #(  ).
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> names [
	^ names
		ifNil:
		[
			names := self defaultNames.
		].
]

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultBones [
	^ ByteArray new.
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> bones [
	^ bones
		ifNil:
		[
			bones := self defaultBones.
		].
]

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultGroups [
	^ ByteArray new.
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> groups [
	^ groups
		ifNil:
		[
			groups := self defaultGroups.
		].
]

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultMasks [
	^ ByteArray new.
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> masks [
	^ masks
		ifNil:
		[
			masks := self defaultMasks.
		].
]

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultShapes [
	^ ByteArray new.
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> shapes [
	^ shapes
		ifNil:
		[
			shapes := self defaultShapes.
		].
]

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultSizes [
	^ ByteArray new.
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> sizes [
	^ sizes
		ifNil:
		[
			sizes := self defaultSizes.
		].
]

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultPositions [
	^ ByteArray new.
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> positions [
	^ positions
		ifNil:
		[
			positions := self defaultPositions.
		].
]

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultRotations [
	^ ByteArray new.
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> rotations [
	^ rotations
		ifNil:
		[
			rotations := self defaultRotations.
		].
]

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultMasses [
	^ ByteArray new.
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> masses [
	^ masses
		ifNil:
		[
			masses := self defaultMasses.
		].
]

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultLinearDampings [
	^ ByteArray new.
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> linearDampings [
	^ linearDampings
		ifNil:
		[
			linearDampings := self defaultLinearDampings.
		].
]

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultAngularDampings [
	^ ByteArray new.
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> angularDampings [
	^ angularDampings
		ifNil:
		[
			angularDampings := self defaultAngularDampings.
		].
]

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultRestitutions [
	^ ByteArray new.
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> restitutions [
	^ restitutions
		ifNil:
		[
			restitutions := self defaultRestitutions.
		].
]

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultFrictions [
	^ ByteArray new.
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> frictions [
	^ frictions
		ifNil:
		[
			frictions := self defaultFrictions.
		].
]

{ #category : 'defaults' }
BodiesPhysicsSceneRudesheim >> defaultModes [
	^ ByteArray new.
]

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> modes [
	^ modes
		ifNil:
		[
			modes := self defaultModes.
		].
]

{ #category : 'instance creation' }
BodiesPhysicsSceneRudesheim class >> count: aCountInteger [
	^ self new
		setCount:	aCountInteger;
		yourself.
]

{ #category : 'initialization' }
BodiesPhysicsSceneRudesheim >> setCount: aCountInteger [
	|
		wordBytes
		vectorBytes
	|

	wordBytes := aCountInteger * 4.
	vectorBytes := aCountInteger * 12.

	names :=
		Array
			new:	aCountInteger.

	bones :=
		ByteArray
			new:	wordBytes.

	groups :=
		ByteArray
			new:	aCountInteger.

	masks :=
		ByteArray
			new:	aCountInteger * 2.

	shapes :=
		ByteArray
			new:	aCountInteger.

	sizes :=
		ByteArray
			new:	vectorBytes.

	positions :=
		ByteArray
			new:	vectorBytes.

	rotations :=
		ByteArray
			new:	aCountInteger * 16.

	masses :=
		ByteArray
			new:	wordBytes.

	linearDampings :=
		ByteArray
			new:	wordBytes.

	angularDampings :=
		ByteArray
			new:	wordBytes.

	restitutions :=
		ByteArray
			new:	wordBytes.

	frictions :=
		ByteArray
			new:	wordBytes.

	modes :=
		ByteArray
			new:	aCountInteger.
]

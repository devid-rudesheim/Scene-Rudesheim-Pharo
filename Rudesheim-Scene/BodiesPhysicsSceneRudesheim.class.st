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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> names: anArray [
	names := anArray.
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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> bones: aByteArray [
	bones := aByteArray.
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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> groups: aByteArray [
	groups := aByteArray.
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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> masks: aByteArray [
	masks := aByteArray.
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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> shapes: aByteArray [
	shapes := aByteArray.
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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> sizes: aByteArray [
	sizes := aByteArray.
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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> positions: aByteArray [
	positions := aByteArray.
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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> rotations: aByteArray [
	rotations := aByteArray.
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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> masses: aByteArray [
	masses := aByteArray.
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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> linearDampings: aByteArray [
	linearDampings := aByteArray.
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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> angularDampings: aByteArray [
	angularDampings := aByteArray.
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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> restitutions: aByteArray [
	restitutions := aByteArray.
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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> frictions: aByteArray [
	frictions := aByteArray.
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

{ #category : 'accessing' }
BodiesPhysicsSceneRudesheim >> modes: aByteArray [
	modes := aByteArray.
]

{ #category : 'instance creation' }
BodiesPhysicsSceneRudesheim class >> count: aCountInteger [
	^ self new
		allocate:	aCountInteger;
		yourself.
]

{ #category : 'initialization' }
BodiesPhysicsSceneRudesheim >> allocate: aCountInteger [
	self
		names:
		(
			Array
				new:	aCountInteger
		);
		bones:
		(
			ByteArray
				new:	aCountInteger * 4
		);
		groups:
		(
			ByteArray
				new:	aCountInteger
		);
		masks:
		(
			ByteArray
				new:	aCountInteger * 2
		);
		shapes:
		(
			ByteArray
				new:	aCountInteger
		);
		sizes:
		(
			ByteArray
				new:	aCountInteger * 12
		);
		positions:
		(
			ByteArray
				new:	aCountInteger * 12
		);
		rotations:
		(
			ByteArray
				new:	aCountInteger * 16
		);
		masses:
		(
			ByteArray
				new:	aCountInteger * 4
		);
		linearDampings:
		(
			ByteArray
				new:	aCountInteger * 4
		);
		angularDampings:
		(
			ByteArray
				new:	aCountInteger * 4
		);
		restitutions:
		(
			ByteArray
				new:	aCountInteger * 4
		);
		frictions:
		(
			ByteArray
				new:	aCountInteger * 4
		);
		modes:
		(
			ByteArray
				new:	aCountInteger
		).
]

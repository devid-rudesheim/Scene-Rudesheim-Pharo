"
Physics joints as one ByteArray per attribute. Limits and springs are per axis.
"
Class {
	#name : 'JointsPhysicsSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'names',
		'types',
		'bodiesA',
		'bodiesB',
		'positions',
		'rotations',
		'translationLower',
		'translationUpper',
		'rotationLower',
		'rotationUpper',
		'translationSprings',
		'rotationSprings'
	],
	#category : 'Rudesheim-Scene-Assets',
	#package : 'Rudesheim-Scene',
	#tag : 'Assets'
}

{ #category : 'defaults' }
JointsPhysicsSceneRudesheim >> defaultNames [
	^ #(  ).
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> names [
	^ names
		ifNil:
		[
			names := self defaultNames.
		].
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> names: anArray [
	names := anArray.
]

{ #category : 'defaults' }
JointsPhysicsSceneRudesheim >> defaultTypes [
	^ ByteArray new.
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> types [
	^ types
		ifNil:
		[
			types := self defaultTypes.
		].
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> types: aByteArray [
	types := aByteArray.
]

{ #category : 'defaults' }
JointsPhysicsSceneRudesheim >> defaultBodiesA [
	^ ByteArray new.
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> bodiesA [
	^ bodiesA
		ifNil:
		[
			bodiesA := self defaultBodiesA.
		].
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> bodiesA: aByteArray [
	bodiesA := aByteArray.
]

{ #category : 'defaults' }
JointsPhysicsSceneRudesheim >> defaultBodiesB [
	^ ByteArray new.
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> bodiesB [
	^ bodiesB
		ifNil:
		[
			bodiesB := self defaultBodiesB.
		].
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> bodiesB: aByteArray [
	bodiesB := aByteArray.
]

{ #category : 'defaults' }
JointsPhysicsSceneRudesheim >> defaultPositions [
	^ ByteArray new.
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> positions [
	^ positions
		ifNil:
		[
			positions := self defaultPositions.
		].
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> positions: aByteArray [
	positions := aByteArray.
]

{ #category : 'defaults' }
JointsPhysicsSceneRudesheim >> defaultRotations [
	^ ByteArray new.
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> rotations [
	^ rotations
		ifNil:
		[
			rotations := self defaultRotations.
		].
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> rotations: aByteArray [
	rotations := aByteArray.
]

{ #category : 'defaults' }
JointsPhysicsSceneRudesheim >> defaultTranslationLower [
	^ ByteArray new.
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> translationLower [
	^ translationLower
		ifNil:
		[
			translationLower := self defaultTranslationLower.
		].
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> translationLower: aByteArray [
	translationLower := aByteArray.
]

{ #category : 'defaults' }
JointsPhysicsSceneRudesheim >> defaultTranslationUpper [
	^ ByteArray new.
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> translationUpper [
	^ translationUpper
		ifNil:
		[
			translationUpper := self defaultTranslationUpper.
		].
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> translationUpper: aByteArray [
	translationUpper := aByteArray.
]

{ #category : 'defaults' }
JointsPhysicsSceneRudesheim >> defaultRotationLower [
	^ ByteArray new.
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> rotationLower [
	^ rotationLower
		ifNil:
		[
			rotationLower := self defaultRotationLower.
		].
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> rotationLower: aByteArray [
	rotationLower := aByteArray.
]

{ #category : 'defaults' }
JointsPhysicsSceneRudesheim >> defaultRotationUpper [
	^ ByteArray new.
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> rotationUpper [
	^ rotationUpper
		ifNil:
		[
			rotationUpper := self defaultRotationUpper.
		].
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> rotationUpper: aByteArray [
	rotationUpper := aByteArray.
]

{ #category : 'defaults' }
JointsPhysicsSceneRudesheim >> defaultTranslationSprings [
	^ ByteArray new.
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> translationSprings [
	^ translationSprings
		ifNil:
		[
			translationSprings := self defaultTranslationSprings.
		].
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> translationSprings: aByteArray [
	translationSprings := aByteArray.
]

{ #category : 'defaults' }
JointsPhysicsSceneRudesheim >> defaultRotationSprings [
	^ ByteArray new.
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> rotationSprings [
	^ rotationSprings
		ifNil:
		[
			rotationSprings := self defaultRotationSprings.
		].
]

{ #category : 'accessing' }
JointsPhysicsSceneRudesheim >> rotationSprings: aByteArray [
	rotationSprings := aByteArray.
]

{ #category : 'instance creation' }
JointsPhysicsSceneRudesheim class >> count: aCountInteger [
	^ self new
		allocate:	aCountInteger;
		yourself.
]

{ #category : 'initialization' }
JointsPhysicsSceneRudesheim >> allocate: aCountInteger [
	self
		names:
		(
			Array
				new:	aCountInteger
		);
		types:
		(
			ByteArray
				new:	aCountInteger
		);
		bodiesA:
		(
			ByteArray
				new:	aCountInteger * 4
		);
		bodiesB:
		(
			ByteArray
				new:	aCountInteger * 4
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
		translationLower:
		(
			ByteArray
				new:	aCountInteger * 12
		);
		translationUpper:
		(
			ByteArray
				new:	aCountInteger * 12
		);
		rotationLower:
		(
			ByteArray
				new:	aCountInteger * 12
		);
		rotationUpper:
		(
			ByteArray
				new:	aCountInteger * 12
		);
		translationSprings:
		(
			ByteArray
				new:	aCountInteger * 12
		);
		rotationSprings:
		(
			ByteArray
				new:	aCountInteger * 12
		).
]

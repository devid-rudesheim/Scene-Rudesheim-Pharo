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

{ #category : 'instance creation' }
JointsPhysicsSceneRudesheim class >> count: aCountInteger [
	^ self new
		setCount:	aCountInteger;
		yourself.
]

{ #category : 'initialization' }
JointsPhysicsSceneRudesheim >> setCount: aCountInteger [
	|
		wordBytes
		vectorBytes
	|

	wordBytes := aCountInteger * 4.
	vectorBytes := aCountInteger * 12.

	names :=
		Array
			new:	aCountInteger.

	types :=
		ByteArray
			new:	aCountInteger.

	bodiesA :=
		ByteArray
			new:	wordBytes.

	bodiesB :=
		ByteArray
			new:	wordBytes.

	positions :=
		ByteArray
			new:	vectorBytes.

	rotations :=
		ByteArray
			new:	aCountInteger * 16.

	translationLower :=
		ByteArray
			new:	vectorBytes.

	translationUpper :=
		ByteArray
			new:	vectorBytes.

	rotationLower :=
		ByteArray
			new:	vectorBytes.

	rotationUpper :=
		ByteArray
			new:	vectorBytes.

	translationSprings :=
		ByteArray
			new:	vectorBytes.

	rotationSprings :=
		ByteArray
			new:	vectorBytes.
]

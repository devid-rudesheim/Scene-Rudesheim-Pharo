"
What a motion reader answers: the bones of the file and the motion in the coordinates of the file. Subclasses interpolate between the keys of their format.
"
Class {
	#name : 'SourceMotionSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'source',
		'license',
		'contentHash',
		'frameRate',
		'isLooping',
		'convention',
		'bones'
	],
	#category : 'Rudesheim-Scene-Import-Source',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Source'
}

{ #category : 'defaults' }
SourceMotionSceneRudesheim >> defaultName [
	^ ''.
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> name [
	^ name
		ifNil:
		[
			name := self defaultName.
		].
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> name: aString [
	name := aString.
]

{ #category : 'defaults' }
SourceMotionSceneRudesheim >> defaultSource [
	^ ''.
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> source [
	^ source
		ifNil:
		[
			source := self defaultSource.
		].
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> source: aString [
	source := aString.
]

{ #category : 'defaults' }
SourceMotionSceneRudesheim >> defaultLicense [
	^ ''.
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> license [
	^ license
		ifNil:
		[
			license := self defaultLicense.
		].
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> license: aString [
	license := aString.
]

{ #category : 'defaults' }
SourceMotionSceneRudesheim >> defaultContentHash [
	^ ''.
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> contentHash [
	^ contentHash
		ifNil:
		[
			contentHash := self defaultContentHash.
		].
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> contentHash: aString [
	contentHash := aString.
]

{ #category : 'defaults' }
SourceMotionSceneRudesheim >> defaultFrameRate [
	^ 30.
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> frameRate [
	^ frameRate
		ifNil:
		[
			frameRate := self defaultFrameRate.
		].
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> frameRate: aNumber [
	frameRate := aNumber.
]

{ #category : 'defaults' }
SourceMotionSceneRudesheim >> defaultIsLooping [
	^ false.
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> isLooping [
	^ isLooping
		ifNil:
		[
			isLooping := self defaultIsLooping.
		].
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> isLooping: aBoolean [
	isLooping := aBoolean.
]

{ #category : 'defaults' }
SourceMotionSceneRudesheim >> defaultConvention [
	^ Rudesheim Scene Convention new.
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> convention [
	^ convention
		ifNil:
		[
			convention := self defaultConvention.
		].
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> convention: aConventionSceneRudesheim [
	convention := aConventionSceneRudesheim.
]

{ #category : 'defaults' }
SourceMotionSceneRudesheim >> defaultBones [
	^ #(  ).
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> bones [
	^ bones
		ifNil:
		[
			bones := self defaultBones.
		].
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> bones: anArray [
	bones := anArray.
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> startTime [
	^ self subclassResponsibility.
]

{ #category : 'accessing' }
SourceMotionSceneRudesheim >> endTime [
	^ self subclassResponsibility.
]

{ #category : 'sampling' }
SourceMotionSceneRudesheim >> boneTransformsAt: aSecondsNumber [
	"one transform per bone, in the space of the whole source model"
	^ self subclassResponsibility.
]

{ #category : 'sampling' }
SourceMotionSceneRudesheim >> morphWeightsAt: aSecondsNumber [
	"weights by morph name"
	^ self subclassResponsibility.
]

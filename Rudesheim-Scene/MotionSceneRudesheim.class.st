"
A motion sampled at a constant rate. It is an asset of its own: bones and morphs of a graphics model are found by name.
"
Class {
	#name : 'MotionSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'source',
		'license',
		'contentHash',
		'frameRate',
		'frameCount',
		'isLooping',
		'boneTracks',
		'morphTracks'
	],
	#category : 'Rudesheim-Scene-Assets',
	#package : 'Rudesheim-Scene',
	#tag : 'Assets'
}

{ #category : 'defaults' }
MotionSceneRudesheim >> defaultName [
	^ ''.
]

{ #category : 'accessing' }
MotionSceneRudesheim >> name [
	^ name
		ifNil:
		[
			name := self defaultName.
		].
]

{ #category : 'accessing' }
MotionSceneRudesheim >> name: aString [
	name := aString.
]

{ #category : 'defaults' }
MotionSceneRudesheim >> defaultSource [
	^ ''.
]

{ #category : 'accessing' }
MotionSceneRudesheim >> source [
	^ source
		ifNil:
		[
			source := self defaultSource.
		].
]

{ #category : 'accessing' }
MotionSceneRudesheim >> source: aString [
	source := aString.
]

{ #category : 'defaults' }
MotionSceneRudesheim >> defaultLicense [
	^ ''.
]

{ #category : 'accessing' }
MotionSceneRudesheim >> license [
	^ license
		ifNil:
		[
			license := self defaultLicense.
		].
]

{ #category : 'accessing' }
MotionSceneRudesheim >> license: aString [
	license := aString.
]

{ #category : 'defaults' }
MotionSceneRudesheim >> defaultContentHash [
	^ ''.
]

{ #category : 'accessing' }
MotionSceneRudesheim >> contentHash [
	^ contentHash
		ifNil:
		[
			contentHash := self defaultContentHash.
		].
]

{ #category : 'accessing' }
MotionSceneRudesheim >> contentHash: aString [
	contentHash := aString.
]

{ #category : 'defaults' }
MotionSceneRudesheim >> defaultFrameRate [
	^ 30.
]

{ #category : 'accessing' }
MotionSceneRudesheim >> frameRate [
	^ frameRate
		ifNil:
		[
			frameRate := self defaultFrameRate.
		].
]

{ #category : 'accessing' }
MotionSceneRudesheim >> frameRate: aNumber [
	frameRate := aNumber.
]

{ #category : 'defaults' }
MotionSceneRudesheim >> defaultFrameCount [
	^ 1.
]

{ #category : 'accessing' }
MotionSceneRudesheim >> frameCount [
	^ frameCount
		ifNil:
		[
			frameCount := self defaultFrameCount.
		].
]

{ #category : 'accessing' }
MotionSceneRudesheim >> frameCount: anInteger [
	frameCount := anInteger.
]

{ #category : 'defaults' }
MotionSceneRudesheim >> defaultIsLooping [
	^ false.
]

{ #category : 'accessing' }
MotionSceneRudesheim >> isLooping [
	^ isLooping
		ifNil:
		[
			isLooping := self defaultIsLooping.
		].
]

{ #category : 'accessing' }
MotionSceneRudesheim >> isLooping: aBoolean [
	isLooping := aBoolean.
]

{ #category : 'defaults' }
MotionSceneRudesheim >> defaultBoneTracks [
	^ #(  ).
]

{ #category : 'accessing' }
MotionSceneRudesheim >> boneTracks [
	^ boneTracks
		ifNil:
		[
			boneTracks := self defaultBoneTracks.
		].
]

{ #category : 'accessing' }
MotionSceneRudesheim >> boneTracks: anArray [
	boneTracks := anArray.
]

{ #category : 'defaults' }
MotionSceneRudesheim >> defaultMorphTracks [
	^ #(  ).
]

{ #category : 'accessing' }
MotionSceneRudesheim >> morphTracks [
	^ morphTracks
		ifNil:
		[
			morphTracks := self defaultMorphTracks.
		].
]

{ #category : 'accessing' }
MotionSceneRudesheim >> morphTracks: anArray [
	morphTracks := anArray.
]

{ #category : 'accessing' }
MotionSceneRudesheim >> duration [
	^ ( ( self frameCount - 1 ) ) / self frameRate.
]

{ #category : 'accessing' }
MotionSceneRudesheim >> framePositionAt: aSecondsNumber [
	|
		position
		last
	|

	last := self frameCount - 1.

	0 = last
		ifTrue:
		[
			^ 0.
		].

	position := aSecondsNumber * self frameRate.

	self isLooping
		ifTrue:
		[
			^ position \\ last.
		].

	^
	(
		position
			max:	0
	)
		min:	last.
]

{ #category : 'accessing' }
MotionSceneRudesheim >> morphWeightsAt: aSecondsNumber [
	|
		weights
		position
	|

	position :=
		self
			framePositionAt:	aSecondsNumber.

	weights := Dictionary new.

	self morphTracks
		do:
		[ :each |
			weights
				at:	each morphName
				put:
				(
					each
						weightAt:	position
				).
		].

	^ weights.
]

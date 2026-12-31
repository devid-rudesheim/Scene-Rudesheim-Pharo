"
weights: float32, one per frame, or a single value when it never changes.
"
Class {
	#name : 'MorphTrackSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'morphName',
		'weights'
	],
	#category : 'Rudesheim-Scene-Assets',
	#package : 'Rudesheim-Scene',
	#tag : 'Assets'
}

{ #category : 'defaults' }
MorphTrackSceneRudesheim >> defaultMorphName [
	^ ''.
]

{ #category : 'accessing' }
MorphTrackSceneRudesheim >> morphName [
	^ morphName
		ifNil:
		[
			morphName := self defaultMorphName.
		].
]

{ #category : 'accessing' }
MorphTrackSceneRudesheim >> morphName: aString [
	morphName := aString.
]

{ #category : 'defaults' }
MorphTrackSceneRudesheim >> defaultWeights [
	^ ByteArray new.
]

{ #category : 'accessing' }
MorphTrackSceneRudesheim >> weights [
	^ weights
		ifNil:
		[
			weights := self defaultWeights.
		].
]

{ #category : 'accessing' }
MorphTrackSceneRudesheim >> weights: aByteArray [
	weights := aByteArray.
]

{ #category : 'accessing' }
MorphTrackSceneRudesheim >> weightAt: aPositionNumber [
	|
		last
		from
		to
	|

	last := self weights size // 4 - 1.

	from :=
		self weights
			float32AtOffset:
			(
				aPositionNumber floor
					min:	last
			) * 4.

	to :=
		self weights
			float32AtOffset:
			(
				aPositionNumber floor + 1
					min:	last
			) * 4.

	^ from +
	(
		( ( to - from ) ) * ( aPositionNumber - aPositionNumber floor )
	).
]

{ #category : 'instance creation' }
MorphTrackSceneRudesheim class >> morphName: aNameString
weights: aByteArray [
	^ self new
		morphName:	aNameString;
		weights:	aByteArray;
		yourself.
]

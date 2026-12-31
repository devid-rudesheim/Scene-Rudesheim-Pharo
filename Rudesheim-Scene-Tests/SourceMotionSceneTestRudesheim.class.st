"
A source motion given by blocks.
"
Class {
	#name : 'SourceMotionSceneTestRudesheim',
	#superclass : 'SourceMotionSceneRudesheim',
	#instVars : [
		'transforming',
		'weighting'
	],
	#category : 'Rudesheim-Scene-Tests-Convert',
	#package : 'Rudesheim-Scene-Tests',
	#tag : 'Convert'
}

{ #category : 'defaults' }
SourceMotionSceneTestRudesheim >> defaultTransforming [
	^ self
		error:	'transforming is not set'.
]

{ #category : 'accessing' }
SourceMotionSceneTestRudesheim >> transforming [
	^ transforming
		ifNil:
		[
			transforming := self defaultTransforming.
		].
]

{ #category : 'accessing' }
SourceMotionSceneTestRudesheim >> transforming: aBlockClosure [
	transforming := aBlockClosure.
]

{ #category : 'defaults' }
SourceMotionSceneTestRudesheim >> defaultWeighting [
	^
	[ :seconds |
		Dictionary new.
	].
]

{ #category : 'accessing' }
SourceMotionSceneTestRudesheim >> weighting [
	^ weighting
		ifNil:
		[
			weighting := self defaultWeighting.
		].
]

{ #category : 'accessing' }
SourceMotionSceneTestRudesheim >> weighting: aBlockClosure [
	weighting := aBlockClosure.
]

{ #category : 'accessing' }
SourceMotionSceneTestRudesheim >> startTime [
	^ 0.
]

{ #category : 'accessing' }
SourceMotionSceneTestRudesheim >> endTime [
	^ 1.
]

{ #category : 'sampling' }
SourceMotionSceneTestRudesheim >> boneTransformsAt: aSecondsNumber [
	^ self transforming
		value:	aSecondsNumber.
]

{ #category : 'sampling' }
SourceMotionSceneTestRudesheim >> morphWeightsAt: aSecondsNumber [
	^ self weighting
		value:	aSecondsNumber.
]

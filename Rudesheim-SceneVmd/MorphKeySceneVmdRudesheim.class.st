"
One key of a morph.
"
Class {
	#name : 'MorphKeySceneVmdRudesheim',
	#superclass : 'Object',
	#instVars : [
		'frame',
		'weight'
	],
	#category : 'Rudesheim-SceneVmd-Reading',
	#package : 'Rudesheim-SceneVmd',
	#tag : 'Reading'
}

{ #category : 'defaults' }
MorphKeySceneVmdRudesheim >> defaultFrame [
	^ 0.
]

{ #category : 'accessing' }
MorphKeySceneVmdRudesheim >> frame [
	^ frame
		ifNil:
		[
			frame := self defaultFrame.
		].
]

{ #category : 'accessing' }
MorphKeySceneVmdRudesheim >> frame: anInteger [
	frame := anInteger.
]

{ #category : 'defaults' }
MorphKeySceneVmdRudesheim >> defaultWeight [
	^ 0.
]

{ #category : 'accessing' }
MorphKeySceneVmdRudesheim >> weight [
	^ weight
		ifNil:
		[
			weight := self defaultWeight.
		].
]

{ #category : 'accessing' }
MorphKeySceneVmdRudesheim >> weight: aNumber [
	weight := aNumber.
]

{ #category : 'instance creation' }
MorphKeySceneVmdRudesheim class >> frame: aFrameInteger
weight: aWeightNumber [
	^ self new
		frame:	aFrameInteger;
		weight:	aWeightNumber;
		yourself.
]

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
	#category : 'Rudesheim-Scene-Vmd-Reading',
	#package : 'Rudesheim-Scene-Vmd',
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

{ #category : 'instance creation' }
MorphKeySceneVmdRudesheim class >> frame: aFrameInteger
weight: aWeightNumber [
	^ self new
		setFrame:	aFrameInteger
		weight:	aWeightNumber;
		yourself.
]

{ #category : 'initialization' }
MorphKeySceneVmdRudesheim >> setFrame: aFrameInteger
weight: aWeightNumber [
	frame := aFrameInteger.
	weight := aWeightNumber.
]

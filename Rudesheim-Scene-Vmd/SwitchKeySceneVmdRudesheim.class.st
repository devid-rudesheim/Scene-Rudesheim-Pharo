"
Turns inverse kinematics of one bone on or off from a frame on.
"
Class {
	#name : 'SwitchKeySceneVmdRudesheim',
	#superclass : 'Object',
	#instVars : [
		'frame',
		'isEnabled'
	],
	#category : 'Rudesheim-Scene-Vmd-Reading',
	#package : 'Rudesheim-Scene-Vmd',
	#tag : 'Reading'
}

{ #category : 'defaults' }
SwitchKeySceneVmdRudesheim >> defaultFrame [
	^ 0.
]

{ #category : 'accessing' }
SwitchKeySceneVmdRudesheim >> frame [
	^ frame
		ifNil:
		[
			frame := self defaultFrame.
		].
]

{ #category : 'defaults' }
SwitchKeySceneVmdRudesheim >> defaultIsEnabled [
	^ true.
]

{ #category : 'accessing' }
SwitchKeySceneVmdRudesheim >> isEnabled [
	^ isEnabled
		ifNil:
		[
			isEnabled := self defaultIsEnabled.
		].
]

{ #category : 'instance creation' }
SwitchKeySceneVmdRudesheim class >> frame: aFrameInteger
isEnabled: aBoolean [
	^ self new
		setFrame:	aFrameInteger
		isEnabled:	aBoolean;
		yourself.
]

{ #category : 'initialization' }
SwitchKeySceneVmdRudesheim >> setFrame: aFrameInteger
isEnabled: aBoolean [
	frame := aFrameInteger.
	isEnabled := aBoolean.
]

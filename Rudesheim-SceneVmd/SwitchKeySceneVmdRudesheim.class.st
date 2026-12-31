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
	#category : 'Rudesheim-SceneVmd-Reading',
	#package : 'Rudesheim-SceneVmd',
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

{ #category : 'accessing' }
SwitchKeySceneVmdRudesheim >> frame: anInteger [
	frame := anInteger.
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

{ #category : 'accessing' }
SwitchKeySceneVmdRudesheim >> isEnabled: aBoolean [
	isEnabled := aBoolean.
]

{ #category : 'instance creation' }
SwitchKeySceneVmdRudesheim class >> frame: aFrameInteger
isEnabled: aBoolean [
	^ self new
		frame:	aFrameInteger;
		isEnabled:	aBoolean;
		yourself.
]

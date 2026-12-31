"
One key of a bone. curves: CurveSceneVmdRudesheim for x, y, z and the rotation, easing the way to this key.
"
Class {
	#name : 'BoneKeySceneVmdRudesheim',
	#superclass : 'Object',
	#instVars : [
		'frame',
		'position',
		'rotation',
		'curves'
	],
	#category : 'Rudesheim-SceneVmd-Reading',
	#package : 'Rudesheim-SceneVmd',
	#tag : 'Reading'
}

{ #category : 'defaults' }
BoneKeySceneVmdRudesheim >> defaultFrame [
	^ 0.
]

{ #category : 'accessing' }
BoneKeySceneVmdRudesheim >> frame [
	^ frame
		ifNil:
		[
			frame := self defaultFrame.
		].
]

{ #category : 'accessing' }
BoneKeySceneVmdRudesheim >> frame: anInteger [
	frame := anInteger.
]

{ #category : 'defaults' }
BoneKeySceneVmdRudesheim >> defaultPosition [
	^ #( 0 0 0 ).
]

{ #category : 'accessing' }
BoneKeySceneVmdRudesheim >> position [
	^ position
		ifNil:
		[
			position := self defaultPosition.
		].
]

{ #category : 'accessing' }
BoneKeySceneVmdRudesheim >> position: anArray [
	position := anArray.
]

{ #category : 'defaults' }
BoneKeySceneVmdRudesheim >> defaultRotation [
	^ Rudesheim Scene Quaternion new.
]

{ #category : 'accessing' }
BoneKeySceneVmdRudesheim >> rotation [
	^ rotation
		ifNil:
		[
			rotation := self defaultRotation.
		].
]

{ #category : 'accessing' }
BoneKeySceneVmdRudesheim >> rotation: aQuaternionSceneRudesheim [
	rotation := aQuaternionSceneRudesheim.
]

{ #category : 'defaults' }
BoneKeySceneVmdRudesheim >> defaultCurves [
	|
		curveVmdClass
	|

	curveVmdClass := Rudesheim Scene Vmd Curve.

	^
	(
		1
			to:	4
	) asArray
		collect:
		[ :each |
			curveVmdClass new.
		].
]

{ #category : 'accessing' }
BoneKeySceneVmdRudesheim >> curves [
	^ curves
		ifNil:
		[
			curves := self defaultCurves.
		].
]

{ #category : 'accessing' }
BoneKeySceneVmdRudesheim >> curves: anArray [
	curves := anArray.
]

{ #category : 'instance creation' }
BoneKeySceneVmdRudesheim class >> frame: aFrameInteger
position: aPositionArray
rotation: aQuaternionSceneRudesheim
curves: aCurveArray [
	^ self new
		frame:	aFrameInteger;
		position:	aPositionArray;
		rotation:	aQuaternionSceneRudesheim;
		curves:	aCurveArray;
		yourself.
]

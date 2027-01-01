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
	#category : 'Rudesheim-Scene-Vmd-Reading',
	#package : 'Rudesheim-Scene-Vmd',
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

{ #category : 'instance creation' }
BoneKeySceneVmdRudesheim class >> frame: aFrameInteger
position: aPositionArray
rotation: aQuaternionSceneRudesheim
curves: aCurveArray [
	^ self new
		setFrame:	aFrameInteger
		position:	aPositionArray
		rotation:	aQuaternionSceneRudesheim
		curves:	aCurveArray;
		yourself.
]

{ #category : 'initialization' }
BoneKeySceneVmdRudesheim >> setFrame: aFrameInteger
position: aPositionArray
rotation: aQuaternionSceneRudesheim
curves: aCurveArray [
	frame := aFrameInteger.
	position := aPositionArray.
	rotation := aQuaternionSceneRudesheim.
	curves := aCurveArray.
]

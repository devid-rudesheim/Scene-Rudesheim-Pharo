"
One motion of a file. animationIndex counts from 0. modelPath: the model a VMD motion moves.
"
Class {
	#name : 'ManifestMotionEntrySceneRudesheim',
	#superclass : 'ManifestEntrySceneRudesheim',
	#instVars : [
		'animationIndex',
		'frameRate',
		'isLooping',
		'modelPath'
	],
	#category : 'Rudesheim-Scene-Import-Build',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Build'
}

{ #category : 'defaults' }
ManifestMotionEntrySceneRudesheim >> defaultAnimationIndex [
	^ 0.
]

{ #category : 'accessing' }
ManifestMotionEntrySceneRudesheim >> animationIndex [
	^ animationIndex
		ifNil:
		[
			animationIndex := self defaultAnimationIndex.
		].
]

{ #category : 'accessing' }
ManifestMotionEntrySceneRudesheim >> animationIndex: anInteger [
	animationIndex := anInteger.
]

{ #category : 'defaults' }
ManifestMotionEntrySceneRudesheim >> defaultFrameRate [
	^ 30.
]

{ #category : 'accessing' }
ManifestMotionEntrySceneRudesheim >> frameRate [
	^ frameRate
		ifNil:
		[
			frameRate := self defaultFrameRate.
		].
]

{ #category : 'accessing' }
ManifestMotionEntrySceneRudesheim >> frameRate: aNumber [
	frameRate := aNumber.
]

{ #category : 'defaults' }
ManifestMotionEntrySceneRudesheim >> defaultIsLooping [
	^ false.
]

{ #category : 'accessing' }
ManifestMotionEntrySceneRudesheim >> isLooping [
	^ isLooping
		ifNil:
		[
			isLooping := self defaultIsLooping.
		].
]

{ #category : 'accessing' }
ManifestMotionEntrySceneRudesheim >> isLooping: aBoolean [
	isLooping := aBoolean.
]

{ #category : 'building' }
ManifestMotionEntrySceneRudesheim >> addTo: aCatalogSceneRudesheim
from: aBuilderSceneRudesheim [
	aCatalogSceneRudesheim
		addMotion:
		(
			aBuilderSceneRudesheim
				motionFor:	self
		).
]

{ #category : 'defaults' }
ManifestMotionEntrySceneRudesheim >> defaultModelPath [
	^ ''.
]

{ #category : 'accessing' }
ManifestMotionEntrySceneRudesheim >> modelPath [
	^ modelPath
		ifNil:
		[
			modelPath := self defaultModelPath.
		].
]

{ #category : 'accessing' }
ManifestMotionEntrySceneRudesheim >> modelPath: aString [
	modelPath := aString.
]

"
A named line of points on a stage: a route, an outline or the cross section of a piece of ground.
Each point is an array of numbers; what they stand for is up to whoever asks for the path by its name.
"
Class {
	#name : 'PathSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'points'
	],
	#category : 'Rudesheim-Scene-Stage',
	#package : 'Rudesheim-Scene',
	#tag : 'Stage'
}

{ #category : 'defaults' }
PathSceneRudesheim >> defaultName [
	^ self
		error:	'name is not set'.
]

{ #category : 'accessing' }
PathSceneRudesheim >> name [
	^ name
		ifNil:
		[
			name := self defaultName.
		].
]

{ #category : 'accessing' }
PathSceneRudesheim >> name: aString [
	name := aString.
]

{ #category : 'defaults' }
PathSceneRudesheim >> defaultPoints [
	^ self
		error:	'points is not set'.
]

{ #category : 'accessing' }
PathSceneRudesheim >> points [
	^ points
		ifNil:
		[
			points := self defaultPoints.
		].
]

{ #category : 'accessing' }
PathSceneRudesheim >> points: aPointsArray [
	points := aPointsArray.
]

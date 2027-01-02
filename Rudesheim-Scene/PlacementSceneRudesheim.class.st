"
Something that stands somewhere on a stage. kind says what it is and is what a program asks for,
position is { x. y. z }, yaw is in degrees about y, and properties hold what only that kind has.
"
Class {
	#name : 'PlacementSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'kind',
		'position',
		'yaw',
		'properties'
	],
	#category : 'Rudesheim-Scene-Stage',
	#package : 'Rudesheim-Scene',
	#tag : 'Stage'
}

{ #category : 'defaults' }
PlacementSceneRudesheim >> defaultKind [
	^ self
		error:	'kind is not set'.
]

{ #category : 'accessing' }
PlacementSceneRudesheim >> kind [
	^ kind
		ifNil:
		[
			kind := self defaultKind.
		].
]

{ #category : 'accessing' }
PlacementSceneRudesheim >> kind: aSymbol [
	kind := aSymbol.
]

{ #category : 'defaults' }
PlacementSceneRudesheim >> defaultPosition [
	^ self
		error:	'position is not set'.
]

{ #category : 'accessing' }
PlacementSceneRudesheim >> position [
	^ position
		ifNil:
		[
			position := self defaultPosition.
		].
]

{ #category : 'accessing' }
PlacementSceneRudesheim >> position: aPositionArray [
	position := aPositionArray.
]

{ #category : 'defaults' }
PlacementSceneRudesheim >> defaultYaw [
	^ 0.
]

{ #category : 'accessing' }
PlacementSceneRudesheim >> yaw [
	^ yaw
		ifNil:
		[
			yaw := self defaultYaw.
		].
]

{ #category : 'accessing' }
PlacementSceneRudesheim >> yaw: aNumber [
	yaw := aNumber.
]

{ #category : 'defaults' }
PlacementSceneRudesheim >> defaultProperties [
	^ OrderedDictionary new.
]

{ #category : 'accessing' }
PlacementSceneRudesheim >> properties [
	^ properties
		ifNil:
		[
			properties := self defaultProperties.
		].
]

{ #category : 'accessing' }
PlacementSceneRudesheim >> properties: aDictionary [
	properties := aDictionary.
]

{ #category : 'accessing' }
PlacementSceneRudesheim >> propertyNamed: aSymbol [
	^ self properties
		at:	aSymbol.
]

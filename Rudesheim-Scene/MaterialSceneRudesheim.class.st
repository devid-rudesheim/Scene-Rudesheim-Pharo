"
An index range with its colours. Each texture accessor answers an empty or a one element Array.
"
Class {
	#name : 'MaterialSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'indexStart',
		'indexCount',
		'diffuse',
		'ambient',
		'edgeColor',
		'edgeWidth',
		'isEdged',
		'isDoubleSided',
		'baseTextures',
		'sphereTextures',
		'toonTextures',
		'sphereMode'
	],
	#category : 'Rudesheim-Scene-Assets',
	#package : 'Rudesheim-Scene',
	#tag : 'Assets'
}

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultName [
	^ ''.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> name [
	^ name
		ifNil:
		[
			name := self defaultName.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> name: aString [
	name := aString.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultIndexStart [
	^ 0.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> indexStart [
	^ indexStart
		ifNil:
		[
			indexStart := self defaultIndexStart.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> indexStart: anInteger [
	indexStart := anInteger.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultIndexCount [
	^ 0.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> indexCount [
	^ indexCount
		ifNil:
		[
			indexCount := self defaultIndexCount.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> indexCount: anInteger [
	indexCount := anInteger.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultDiffuse [
	^ #( 1 1 1 1 ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> diffuse [
	^ diffuse
		ifNil:
		[
			diffuse := self defaultDiffuse.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> diffuse: anArray [
	diffuse := anArray.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultAmbient [
	^ #( 0 0 0 ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> ambient [
	^ ambient
		ifNil:
		[
			ambient := self defaultAmbient.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> ambient: anArray [
	ambient := anArray.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultEdgeColor [
	^ #( 0 0 0 1 ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> edgeColor [
	^ edgeColor
		ifNil:
		[
			edgeColor := self defaultEdgeColor.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> edgeColor: anArray [
	edgeColor := anArray.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultEdgeWidth [
	^ 0.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> edgeWidth [
	^ edgeWidth
		ifNil:
		[
			edgeWidth := self defaultEdgeWidth.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> edgeWidth: aNumber [
	edgeWidth := aNumber.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultIsEdged [
	^ false.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> isEdged [
	^ isEdged
		ifNil:
		[
			isEdged := self defaultIsEdged.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> isEdged: aBoolean [
	isEdged := aBoolean.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultIsDoubleSided [
	^ false.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> isDoubleSided [
	^ isDoubleSided
		ifNil:
		[
			isDoubleSided := self defaultIsDoubleSided.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> isDoubleSided: aBoolean [
	isDoubleSided := aBoolean.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultBaseTextures [
	^ #(  ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> baseTextures [
	^ baseTextures
		ifNil:
		[
			baseTextures := self defaultBaseTextures.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> baseTextures: anArray [
	baseTextures := anArray.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultSphereTextures [
	^ #(  ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> sphereTextures [
	^ sphereTextures
		ifNil:
		[
			sphereTextures := self defaultSphereTextures.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> sphereTextures: anArray [
	sphereTextures := anArray.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultToonTextures [
	^ #(  ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> toonTextures [
	^ toonTextures
		ifNil:
		[
			toonTextures := self defaultToonTextures.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> toonTextures: anArray [
	toonTextures := anArray.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultSphereMode [
	^ 0.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> sphereMode [
	^ sphereMode
		ifNil:
		[
			sphereMode := self defaultSphereMode.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> sphereMode: anInteger [
	sphereMode := anInteger.
]

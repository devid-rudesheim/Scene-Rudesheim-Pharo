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

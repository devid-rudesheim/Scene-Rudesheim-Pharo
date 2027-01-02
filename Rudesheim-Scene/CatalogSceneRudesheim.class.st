"
The root object of an asset database.
"
Class {
	#name : 'CatalogSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'graphicsModelsByName',
		'texturesByHash',
		'motionsByName',
		'stagesByName'
	],
	#category : 'Rudesheim-Scene-Store',
	#package : 'Rudesheim-Scene',
	#tag : 'Store'
}

{ #category : 'defaults' }
CatalogSceneRudesheim >> defaultGraphicsModelsByName [
	^ OrderedDictionary new.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> graphicsModelsByName [
	^ graphicsModelsByName
		ifNil:
		[
			graphicsModelsByName := self defaultGraphicsModelsByName.
		].
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> graphicsModelsByName: aDictionary [
	graphicsModelsByName := aDictionary.
]

{ #category : 'defaults' }
CatalogSceneRudesheim >> defaultTexturesByHash [
	^ Dictionary new.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> texturesByHash [
	^ texturesByHash
		ifNil:
		[
			texturesByHash := self defaultTexturesByHash.
		].
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> texturesByHash: aDictionary [
	texturesByHash := aDictionary.
]

{ #category : 'adding' }
CatalogSceneRudesheim >> shareTextures: anArray [
	^ anArray
		collect:
		[ :each |
			self texturesByHash
				at:	each contentHash
				ifAbsentPut:
				[
					each.
				].
		].
]

{ #category : 'adding' }
CatalogSceneRudesheim >> add: aGraphicsModelSceneRudesheim [
	(
		self graphicsModelsByName
			includesKey:	aGraphicsModelSceneRudesheim name
	)
		ifTrue:
		[
			self
				error:	'two graphics models are named ' , aGraphicsModelSceneRudesheim name.
		].

	aGraphicsModelSceneRudesheim materials
		do:
		[ :each |
			each
				baseTextures:
				(
					self
						shareTextures:	each baseTextures
				).

			each
				sphereTextures:
				(
					self
						shareTextures:	each sphereTextures
				).

			each
				toonTextures:
				(
					self
						shareTextures:	each toonTextures
				).
		].

	self graphicsModelsByName
		at:	aGraphicsModelSceneRudesheim name
		put:	aGraphicsModelSceneRudesheim.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> graphicsModelNames [
	^ self graphicsModelsByName keys asArray.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> graphicsModelNamed: aString [
	^ self graphicsModelsByName
		at:	aString.
]

{ #category : 'enumerating' }
CatalogSceneRudesheim >> graphicsModelsDo: aBlockClosure [
	self graphicsModelsByName
		valuesDo:	aBlockClosure.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> sharedObjects [
	^
	(
		self graphicsModelsByName values
			flatCollect:
			[ :each |
				each sharedObjects.
			]
	) asIdentitySet asArray , self motionsByName values asArray.
]

{ #category : 'defaults' }
CatalogSceneRudesheim >> defaultMotionsByName [
	^ OrderedDictionary new.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> motionsByName [
	^ motionsByName
		ifNil:
		[
			motionsByName := self defaultMotionsByName.
		].
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> motionsByName: aDictionary [
	motionsByName := aDictionary.
]

{ #category : 'adding' }
CatalogSceneRudesheim >> addMotion: aMotionSceneRudesheim [
	(
		self motionsByName
			includesKey:	aMotionSceneRudesheim name
	)
		ifTrue:
		[
			self
				error:	'two motions are named ' , aMotionSceneRudesheim name.
		].

	self motionsByName
		at:	aMotionSceneRudesheim name
		put:	aMotionSceneRudesheim.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> motionNames [
	^ self motionsByName keys asArray.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> motionNamed: aString [
	^ self motionsByName
		at:	aString.
]

{ #category : 'defaults' }
CatalogSceneRudesheim >> defaultStagesByName [
	^ OrderedDictionary new.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> stagesByName [
	^ stagesByName
		ifNil:
		[
			stagesByName := self defaultStagesByName.
		].
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> stagesByName: aDictionary [
	stagesByName := aDictionary.
]

{ #category : 'adding' }
CatalogSceneRudesheim >> addStage: aStageSceneRudesheim [
	(
		self stagesByName
			includesKey:	aStageSceneRudesheim name
	)
		ifTrue:
		[
			self
				error:	'two stages are named ' , aStageSceneRudesheim name.
		].

	self stagesByName
		at:	aStageSceneRudesheim name
		put:	aStageSceneRudesheim.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> stageNames [
	^ self stagesByName keys asArray.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> stageNamed: aString [
	^ self stagesByName
		at:	aString.
]

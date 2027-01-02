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
		'stagesByName',
		'attachmentsByName'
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
		addRudesheim:	aGraphicsModelSceneRudesheim
		kind:	'graphics models'.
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
			flatCollect:	#sharedObjects
	) asIdentitySet asArray , self motionsByName values asArray , self attachmentsByName values asArray.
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

{ #category : 'adding' }
CatalogSceneRudesheim >> addMotion: aMotionSceneRudesheim [
	self motionsByName
		addRudesheim:	aMotionSceneRudesheim
		kind:	'motions'.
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

{ #category : 'adding' }
CatalogSceneRudesheim >> addStage: aStageSceneRudesheim [
	self stagesByName
		addRudesheim:	aStageSceneRudesheim
		kind:	'stages'.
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

{ #category : 'defaults' }
CatalogSceneRudesheim >> defaultAttachmentsByName [
	^ OrderedDictionary new.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> attachmentsByName [
	^ attachmentsByName
		ifNil:
		[
			attachmentsByName := self defaultAttachmentsByName.
		].
]

{ #category : 'adding' }
CatalogSceneRudesheim >> addAttachment: anAttachmentObject [
	"an object of the application made while the database is built. It answers its name"
	self attachmentsByName
		addRudesheim:	anAttachmentObject
		kind:	'attachments'.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> attachmentNames [
	^ self attachmentsByName keys asArray.
]

{ #category : 'accessing' }
CatalogSceneRudesheim >> attachmentNamed: aString [
	^ self attachmentsByName
		at:	aString.
]

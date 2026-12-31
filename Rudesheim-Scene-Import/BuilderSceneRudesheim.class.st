"
Builds the whole asset database from a manifest. The old database is replaced only when everything succeeded.
"
Class {
	#name : 'BuilderSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'manifest'
	],
	#category : 'Rudesheim-Scene-Import-Build',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Build'
}

{ #category : 'defaults' }
BuilderSceneRudesheim >> defaultManifest [
	^ self
		error:	'manifest is not set'.
]

{ #category : 'accessing' }
BuilderSceneRudesheim >> manifest [
	^ manifest
		ifNil:
		[
			manifest := self defaultManifest.
		].
]

{ #category : 'instance creation' }
BuilderSceneRudesheim class >> onManifest: aFileReference [
	^ self new
		setManifest:	aFileReference;
		yourself.
]

{ #category : 'accessing' }
BuilderSceneRudesheim >> entries [
	^ self manifest
		readStreamDo:
		[ :stream |
			STON
				fromStream:	stream.
		].
]

{ #category : 'building' }
BuilderSceneRudesheim >> graphicsModelFor: aManifestEntrySceneRudesheim [
	|
		file
		sourceModel
		graphicsModel
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	file :=
		self manifest parent
			resolveString:	aManifestEntrySceneRudesheim path.

	sourceModel :=
	(
		sceneNamespace Reader
			for:	file
	)
		read:	file
		entry:	aManifestEntrySceneRudesheim.

	sourceModel
		setDescriptionBy:	aManifestEntrySceneRudesheim
		file:	file.

	graphicsModel :=
		sceneNamespace Converter
			convert:	sourceModel.

	sceneNamespace Validator
		validate:	graphicsModel.

	^ graphicsModel.
]

{ #category : 'building' }
BuilderSceneRudesheim >> buildInto: aFileReference [
	|
		catalog
		building
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	catalog := sceneNamespace Catalog new.

	self entries
		do:
		[ :each |
			each
				addTo:	catalog
				from:	self.
		].

	building := aFileReference parent / ( aFileReference basename , '.building' ).
	building ensureDeleteAll.

	(
		sceneNamespace Store
			onPath:	building
	)
		write:	catalog.

	aFileReference ensureDeleteAll.

	building
		renameTo:	aFileReference basename.

	^ catalog.
]

{ #category : 'building' }
BuilderSceneRudesheim class >> contentHashOf: aFileReference [
	^
	(
		SHA256
			hashMessage:
			(
				aFileReference
					binaryReadStreamDo:
					[ :stream |
						stream upToEnd.
					]
			)
	) hex.
]

{ #category : 'building' }
BuilderSceneRudesheim >> motionFor: aManifestMotionEntrySceneRudesheim [
	|
		file
		sourceMotion
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	file :=
		self manifest parent
			resolveString:	aManifestMotionEntrySceneRudesheim path.

	sourceMotion :=
	(
		sceneNamespace Reader
			for:	file
	)
		folder:	self manifest parent;
		readMotion:	file
		entry:	aManifestMotionEntrySceneRudesheim.

	sourceMotion
		setDescriptionBy:	aManifestMotionEntrySceneRudesheim
		file:	file.

	^ sceneNamespace MotionConverter
		convert:	sourceMotion.
]

{ #category : 'initialization' }
BuilderSceneRudesheim >> setManifest: aFileReference [
	manifest := aFileReference.
]

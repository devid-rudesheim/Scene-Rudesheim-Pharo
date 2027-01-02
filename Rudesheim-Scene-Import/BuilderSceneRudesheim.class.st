"
Builds the whole asset database from a manifest. The old database is replaced only when everything succeeded.
"
Class {
	#name : 'BuilderSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'manifest',
		'attachments'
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

{ #category : 'instance creation' }
BuilderSceneRudesheim class >> onManifest: aFileReference
attachments: anAttachmentsObject [
	"anAttachmentsObject answers attachmentsFor: a graphics model with the objects the application wants kept for it"
	^ self new
		setManifest:	aFileReference
		attachments:	anAttachmentsObject;
		yourself.
]

{ #category : 'defaults' }
BuilderSceneRudesheim >> defaultAttachments [
	^ Rudesheim Scene NoAttachment.
]

{ #category : 'accessing' }
BuilderSceneRudesheim >> attachments [
	^ attachments
		ifNil:
		[
			attachments := self defaultAttachments.
		].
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

	catalog graphicsModelNames
		do:
		[ :each |
			(
				self attachments
					attachmentsFor:
					(
						catalog
							graphicsModelNamed:	each
					)
			)
				do:
				[ :attachment |
					catalog
						addAttachment:	attachment.
				].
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
					binaryReadStreamDo:	#upToEnd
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

{ #category : 'initialization' }
BuilderSceneRudesheim >> setManifest: aFileReference
attachments: anAttachmentsObject [
	manifest := aFileReference.
	attachments := anAttachmentsObject.
]

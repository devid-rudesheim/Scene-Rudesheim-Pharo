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

{ #category : 'accessing' }
BuilderSceneRudesheim >> manifest: aFileReference [
	manifest := aFileReference.
]

{ #category : 'instance creation' }
BuilderSceneRudesheim class >> onManifest: aFileReference [
	^ self new
		manifest:	aFileReference;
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
	|

	file :=
		self manifest parent
			resolveString:	aManifestEntrySceneRudesheim path.

	sourceModel :=
	(
		ReaderSceneRudesheim
			for:	file
	)
		read:	file
		entry:	aManifestEntrySceneRudesheim.

	sourceModel
		name:	aManifestEntrySceneRudesheim name;
		license:	aManifestEntrySceneRudesheim license;
		source:	aManifestEntrySceneRudesheim path;
		contentHash:
		(
			self
				contentHashOf:	file
		).

	graphicsModel :=
		ConverterSceneRudesheim
			convert:	sourceModel.

	ValidatorSceneRudesheim
		validate:	graphicsModel.

	^ graphicsModel.
]

{ #category : 'building' }
BuilderSceneRudesheim >> buildInto: aFileReference [
	|
		catalog
		building
	|

	catalog := CatalogSceneRudesheim new.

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
		StoreSceneRudesheim
			onPath:	building
	)
		write:	catalog.

	aFileReference ensureDeleteAll.

	building
		renameTo:	aFileReference basename.

	^ catalog.
]

{ #category : 'building' }
BuilderSceneRudesheim >> contentHashOf: aFileReference [
	^ self class
		contentHashOf:	aFileReference.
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
	|

	file :=
		self manifest parent
			resolveString:	aManifestMotionEntrySceneRudesheim path.

	sourceMotion :=
	(
		ReaderSceneRudesheim
			for:	file
	)
		folder:	self manifest parent;
		readMotion:	file
		entry:	aManifestMotionEntrySceneRudesheim.

	sourceMotion
		name:	aManifestMotionEntrySceneRudesheim name;
		license:	aManifestMotionEntrySceneRudesheim license;
		source:	aManifestMotionEntrySceneRudesheim path;
		contentHash:
		(
			self
				contentHashOf:	file
		);
		frameRate:	aManifestMotionEntrySceneRudesheim frameRate;
		isLooping:	aManifestMotionEntrySceneRudesheim isLooping.

	^ MotionConverterSceneRudesheim
		convert:	sourceMotion.
]

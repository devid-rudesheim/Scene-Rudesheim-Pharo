Extension { #name : 'SourceMotionSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
SourceMotionSceneRudesheim >> describeBy: aManifestMotionEntrySceneRudesheim
file: aFileReference [
	self
		name:	aManifestMotionEntrySceneRudesheim name;
		license:	aManifestMotionEntrySceneRudesheim license;
		source:	aManifestMotionEntrySceneRudesheim path;
		contentHash:
		(
			Rudesheim Scene Builder
				contentHashOf:	aFileReference
		);
		frameRate:	aManifestMotionEntrySceneRudesheim frameRate;
		isLooping:	aManifestMotionEntrySceneRudesheim isLooping.
]

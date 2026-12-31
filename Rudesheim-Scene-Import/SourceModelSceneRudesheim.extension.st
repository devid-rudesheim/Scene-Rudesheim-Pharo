Extension { #name : 'SourceModelSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
SourceModelSceneRudesheim >> describeBy: aManifestEntrySceneRudesheim
file: aFileReference [
	self
		name:	aManifestEntrySceneRudesheim name;
		license:	aManifestEntrySceneRudesheim license;
		source:	aManifestEntrySceneRudesheim path;
		contentHash:
		(
			Rudesheim Scene Builder
				contentHashOf:	aFileReference
		).
]

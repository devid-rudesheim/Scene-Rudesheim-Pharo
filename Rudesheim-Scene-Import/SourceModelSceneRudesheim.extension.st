Extension { #name : 'SourceModelSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
SourceModelSceneRudesheim >> setDescriptionBy: aManifestEntrySceneRudesheim
file: aFileReference [
	name := aManifestEntrySceneRudesheim name.
	license := aManifestEntrySceneRudesheim license.
	source := aManifestEntrySceneRudesheim path.

	contentHash :=
		Rudesheim Scene Builder
			contentHashOf:	aFileReference.
]

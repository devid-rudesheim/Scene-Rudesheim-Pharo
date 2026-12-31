Extension { #name : 'SourceMotionSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
SourceMotionSceneRudesheim >> setDescriptionBy: aManifestMotionEntrySceneRudesheim
file: aFileReference [
	name := aManifestMotionEntrySceneRudesheim name.
	license := aManifestMotionEntrySceneRudesheim license.
	source := aManifestMotionEntrySceneRudesheim path.

	contentHash :=
		Rudesheim Scene Builder
			contentHashOf:	aFileReference.

	frameRate := aManifestMotionEntrySceneRudesheim frameRate.
	isLooping := aManifestMotionEntrySceneRudesheim isLooping.
]

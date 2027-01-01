Extension { #name : 'SourceModelSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Fbx' }
SourceModelSceneRudesheim class >> fromFbxReader: aReaderSceneFbxRudesheim [
	^ self new
		setFromFbxReader:	aReaderSceneFbxRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Fbx' }
SourceModelSceneRudesheim >> setFromFbxReader: aReaderSceneFbxRudesheim [
	convention := aReaderSceneFbxRudesheim convention.
	parts := aReaderSceneFbxRudesheim parts.
	bones := aReaderSceneFbxRudesheim bones.
	bodies := aReaderSceneFbxRudesheim bodies.
]

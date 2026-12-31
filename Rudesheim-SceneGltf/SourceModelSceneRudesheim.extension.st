Extension { #name : 'SourceModelSceneRudesheim' }

{ #category : '*Rudesheim-SceneGltf' }
SourceModelSceneRudesheim class >> fromGltfReader: aReaderSceneGltfRudesheim [
	^ self new
		setFromGltfReader:	aReaderSceneGltfRudesheim;
		yourself.
]

{ #category : '*Rudesheim-SceneGltf' }
SourceModelSceneRudesheim >> setFromGltfReader: aReaderSceneGltfRudesheim [
	convention := aReaderSceneGltfRudesheim convention.
	parts := aReaderSceneGltfRudesheim parts.
	bones := aReaderSceneGltfRudesheim bones.
]

Extension { #name : 'SourceModelSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Gltf' }
SourceModelSceneRudesheim class >> fromGltfReader: aReaderSceneGltfRudesheim [
	^ self new
		setFromGltfReader:	aReaderSceneGltfRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Gltf' }
SourceModelSceneRudesheim >> setFromGltfReader: aReaderSceneGltfRudesheim [
	convention := aReaderSceneGltfRudesheim convention.
	parts := aReaderSceneGltfRudesheim parts.
	bones := aReaderSceneGltfRudesheim bones.
]

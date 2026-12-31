Extension { #name : 'SourceModelSceneRudesheim' }

{ #category : '*Rudesheim-SceneGltf' }
SourceModelSceneRudesheim class >> fromGltfReader: aReaderSceneGltfRudesheim [
	^ self new
		initializeFromGltfReader:	aReaderSceneGltfRudesheim;
		yourself.
]

{ #category : '*Rudesheim-SceneGltf' }
SourceModelSceneRudesheim >> initializeFromGltfReader: aReaderSceneGltfRudesheim [
	self
		convention:	aReaderSceneGltfRudesheim convention;
		parts:	aReaderSceneGltfRudesheim parts;
		bones:	aReaderSceneGltfRudesheim bones.
]

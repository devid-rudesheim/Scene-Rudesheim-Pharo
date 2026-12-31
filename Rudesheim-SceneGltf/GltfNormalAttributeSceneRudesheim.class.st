Class {
	#name : 'GltfNormalAttributeSceneRudesheim',
	#superclass : 'GltfAttributeSceneRudesheim',
	#category : 'Rudesheim-SceneGltf-Attributes',
	#package : 'Rudesheim-SceneGltf',
	#tag : 'Attributes'
}

{ #category : 'accessing' }
GltfNormalAttributeSceneRudesheim class >> key [
	^ 'NORMAL'.
]

{ #category : 'reading' }
GltfNormalAttributeSceneRudesheim class >> read: aDictionary
in: aDocumentSceneGltfRudesheim [
	^ Rudesheim Scene Bytes
		bytesOfFloats:
		(
			self
				required:	aDictionary
				in:	aDocumentSceneGltfRudesheim
		).
]

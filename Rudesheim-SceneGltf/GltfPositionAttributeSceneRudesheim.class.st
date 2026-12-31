Class {
	#name : 'GltfPositionAttributeSceneRudesheim',
	#superclass : 'GltfAttributeSceneRudesheim',
	#category : 'Rudesheim-SceneGltf-Attributes',
	#package : 'Rudesheim-SceneGltf',
	#tag : 'Attributes'
}

{ #category : 'accessing' }
GltfPositionAttributeSceneRudesheim class >> key [
	^ 'POSITION'.
]

{ #category : 'reading' }
GltfPositionAttributeSceneRudesheim class >> read: aDictionary
in: aDocumentSceneGltfRudesheim [
	^ Rudesheim Scene Bytes
		bytesOfFloats:
		(
			self
				required:	aDictionary
				in:	aDocumentSceneGltfRudesheim
		).
]

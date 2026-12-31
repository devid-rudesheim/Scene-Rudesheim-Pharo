Class {
	#name : 'GltfJointWeightAttributeSceneRudesheim',
	#superclass : 'GltfAttributeSceneRudesheim',
	#category : 'Rudesheim-SceneGltf-Attributes',
	#package : 'Rudesheim-SceneGltf',
	#tag : 'Attributes'
}

{ #category : 'accessing' }
GltfJointWeightAttributeSceneRudesheim class >> key [
	^ 'WEIGHTS_0'.
]

{ #category : 'reading' }
GltfJointWeightAttributeSceneRudesheim class >> read: aDictionary
in: aDocumentSceneGltfRudesheim [
	^ Rudesheim Scene Bytes
		bytesOfFloats:
		(
			self
				required:	aDictionary
				in:	aDocumentSceneGltfRudesheim
		).
]

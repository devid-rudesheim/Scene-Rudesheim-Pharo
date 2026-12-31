Class {
	#name : 'GltfTextureCoordinateAttributeSceneRudesheim',
	#superclass : 'GltfAttributeSceneRudesheim',
	#category : 'Rudesheim-SceneGltf-Attributes',
	#package : 'Rudesheim-SceneGltf',
	#tag : 'Attributes'
}

{ #category : 'accessing' }
GltfTextureCoordinateAttributeSceneRudesheim class >> key [
	^ 'TEXCOORD_0'.
]

{ #category : 'reading' }
GltfTextureCoordinateAttributeSceneRudesheim class >> read: aDictionary
in: aDocumentSceneGltfRudesheim [
	(
		aDictionary
			includesKey:	self key
	)
		ifFalse:
		[
			^ ByteArray new.
		].

	^ BytesSceneRudesheim
		bytesOfFloats:
		(
			self
				required:	aDictionary
				in:	aDocumentSceneGltfRudesheim
		).
]

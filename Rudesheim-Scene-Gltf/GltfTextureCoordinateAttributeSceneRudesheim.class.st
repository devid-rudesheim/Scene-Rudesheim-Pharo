Class {
	#name : 'GltfTextureCoordinateAttributeSceneRudesheim',
	#superclass : 'GltfAttributeSceneRudesheim',
	#category : 'Rudesheim-Scene-Gltf-Attributes',
	#package : 'Rudesheim-Scene-Gltf',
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

	^ Rudesheim Scene Bytes
		bytesOfFloats:
		(
			self
				required:	aDictionary
				in:	aDocumentSceneGltfRudesheim
		).
]

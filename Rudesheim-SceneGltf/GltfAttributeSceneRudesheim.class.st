"
Reads one attribute of a glTF primitive as the ByteArray of a source part.
"
Class {
	#name : 'GltfAttributeSceneRudesheim',
	#superclass : 'Object',
	#category : 'Rudesheim-SceneGltf-Attributes',
	#package : 'Rudesheim-SceneGltf',
	#tag : 'Attributes'
}

{ #category : 'reading' }
GltfAttributeSceneRudesheim class >> required: aDictionary
in: aDocumentSceneGltfRudesheim [
	|
		accessor
	|

	accessor :=
		aDictionary
			at:	self key
			ifAbsent:
			[
				Error
					signal:	'a mesh has no ' , self key.
			].

	^ aDocumentSceneGltfRudesheim
		valuesOfAccessor:	accessor.
]

{ #category : 'reading' }
GltfAttributeSceneRudesheim class >> read: aDictionary
in: aDocumentSceneGltfRudesheim [
	"floats that the primitive must have"
	^ Rudesheim Scene Bytes
		bytesOfFloats:
		(
			self
				required:	aDictionary
				in:	aDocumentSceneGltfRudesheim
		).
]

"
Reads one attribute of a glTF primitive as the ByteArray of a source part.
"
Trait {
	#name : 'TGltfAttributeSceneRudesheim',
	#category : 'Rudesheim-Scene-Gltf-Attributes',
	#package : 'Rudesheim-Scene-Gltf',
	#tag : 'Attributes'
}

{ #category : 'reading' }
TGltfAttributeSceneRudesheim classSide >> required: aDictionary
in: aDocumentSceneGltfRudesheim [
	|
		accessor
	|

	accessor :=
		aDictionary
			at:	self key
			ifAbsent:
			[
				self
					error:	'a mesh has no ' , self key.
			].

	^ aDocumentSceneGltfRudesheim
		valuesOfAccessor:	accessor.
]

{ #category : 'reading' }
TGltfAttributeSceneRudesheim classSide >> read: aDictionary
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

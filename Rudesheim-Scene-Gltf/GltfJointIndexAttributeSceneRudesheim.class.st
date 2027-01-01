Class {
	#name : 'GltfJointIndexAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TGltfAttributeSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TGltfAttributeSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Gltf-Attributes',
	#package : 'Rudesheim-Scene-Gltf',
	#tag : 'Attributes'
}

{ #category : 'accessing' }
GltfJointIndexAttributeSceneRudesheim class >> key [
	^ 'JOINTS_0'.
]

{ #category : 'reading' }
GltfJointIndexAttributeSceneRudesheim class >> read: aDictionary
in: aDocumentSceneGltfRudesheim [
	(
		aDictionary
			includesKey:	'JOINTS_1'
	)
		ifTrue:
		[
			self
				error:	'more than four joints per vertex'.
		].

	^ Rudesheim Scene Bytes
		bytesOfShorts:
		(
			self
				required:	aDictionary
				in:	aDocumentSceneGltfRudesheim
		).
]

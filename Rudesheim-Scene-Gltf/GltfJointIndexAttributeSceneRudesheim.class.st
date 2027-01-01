Class {
	#name : 'GltfJointIndexAttributeSceneRudesheim',
	#superclass : 'GltfAttributeSceneRudesheim',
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
	|
		joints
		bytes
	|

	(
		aDictionary
			includesKey:	'JOINTS_1'
	)
		ifTrue:
		[
			Error
				signal:	'more than four joints per vertex'.
		].

	joints :=
		self
			required:	aDictionary
			in:	aDocumentSceneGltfRudesheim.

	bytes :=
		ByteArray
			new:	joints size * 2.

	joints
		doWithIndex:
		[ :each :index |
			bytes
				unsignedShortAt:	( index - 1 ) * 2 + 1
				put:	each.
		].

	^ bytes.
]

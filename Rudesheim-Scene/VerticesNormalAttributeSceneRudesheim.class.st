Class {
	#name : 'VerticesNormalAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Attributes',
	#package : 'Rudesheim-Scene',
	#tag : 'Attributes'
}

{ #category : 'reading' }
VerticesNormalAttributeSceneRudesheim class >> read: aVerticesSceneRudesheim [
	^ aVerticesSceneRudesheim normals.
]

{ #category : 'writing' }
VerticesNormalAttributeSceneRudesheim class >> write: aByteArray
to: aVerticesSceneRudesheim [
	aVerticesSceneRudesheim
		normals:	aByteArray.
]

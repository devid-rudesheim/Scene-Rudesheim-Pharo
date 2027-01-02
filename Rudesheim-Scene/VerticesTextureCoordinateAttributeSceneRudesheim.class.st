Class {
	#name : 'VerticesTextureCoordinateAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Attributes',
	#package : 'Rudesheim-Scene',
	#tag : 'Attributes'
}

{ #category : 'reading' }
VerticesTextureCoordinateAttributeSceneRudesheim class >> read: aVerticesSceneRudesheim [
	^ aVerticesSceneRudesheim textureCoordinates.
]

{ #category : 'writing' }
VerticesTextureCoordinateAttributeSceneRudesheim class >> write: aByteArray
to: aVerticesSceneRudesheim [
	aVerticesSceneRudesheim
		textureCoordinates:	aByteArray.
]

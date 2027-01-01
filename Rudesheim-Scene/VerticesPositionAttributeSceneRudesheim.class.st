Class {
	#name : 'VerticesPositionAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Attributes',
	#package : 'Rudesheim-Scene',
	#tag : 'Attributes'
}

{ #category : 'reading' }
VerticesPositionAttributeSceneRudesheim class >> read: aVerticesSceneRudesheim [
	^ aVerticesSceneRudesheim positions.
]

{ #category : 'writing' }
VerticesPositionAttributeSceneRudesheim class >> write: aByteArray
to: aVerticesSceneRudesheim [
	aVerticesSceneRudesheim
		positions:	aByteArray.
]

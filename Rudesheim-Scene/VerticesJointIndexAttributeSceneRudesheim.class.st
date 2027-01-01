Class {
	#name : 'VerticesJointIndexAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Attributes',
	#package : 'Rudesheim-Scene',
	#tag : 'Attributes'
}

{ #category : 'reading' }
VerticesJointIndexAttributeSceneRudesheim class >> read: aVerticesSceneRudesheim [
	^ aVerticesSceneRudesheim jointIndices.
]

{ #category : 'writing' }
VerticesJointIndexAttributeSceneRudesheim class >> write: aByteArray
to: aVerticesSceneRudesheim [
	aVerticesSceneRudesheim
		jointIndices:	aByteArray.
]

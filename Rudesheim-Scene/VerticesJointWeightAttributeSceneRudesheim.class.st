Class {
	#name : 'VerticesJointWeightAttributeSceneRudesheim',
	#superclass : 'Object',
	#category : 'Rudesheim-Scene-Attributes',
	#package : 'Rudesheim-Scene',
	#tag : 'Attributes'
}

{ #category : 'reading' }
VerticesJointWeightAttributeSceneRudesheim class >> read: aVerticesSceneRudesheim [
	^ aVerticesSceneRudesheim jointWeights.
]

{ #category : 'writing' }
VerticesJointWeightAttributeSceneRudesheim class >> write: aByteArray
to: aVerticesSceneRudesheim [
	aVerticesSceneRudesheim
		jointWeights:	aByteArray.
]

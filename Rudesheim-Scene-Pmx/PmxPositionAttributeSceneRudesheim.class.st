Class {
	#name : 'PmxPositionAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TPmxAttributeSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TPmxAttributeSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Attributes',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
PmxPositionAttributeSceneRudesheim class >> read: aMikuSurfModel [
	^ self
		unmirrored:	aMikuSurfModel vertexData
		offset:	0.
]

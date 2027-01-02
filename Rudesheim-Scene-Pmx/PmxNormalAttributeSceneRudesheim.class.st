Class {
	#name : 'PmxNormalAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TPmxAttributeSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TPmxAttributeSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Attributes',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
PmxNormalAttributeSceneRudesheim class >> read: aMikuSurfModel [
	^ self
		unmirrored:	aMikuSurfModel vertexData
		offset:	12.
]

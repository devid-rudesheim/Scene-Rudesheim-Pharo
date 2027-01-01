Class {
	#name : 'PmxNormalAttributeSceneRudesheim',
	#superclass : 'PmxAttributeSceneRudesheim',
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

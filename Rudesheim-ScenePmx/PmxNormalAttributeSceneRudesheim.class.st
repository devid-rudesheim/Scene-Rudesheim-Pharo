Class {
	#name : 'PmxNormalAttributeSceneRudesheim',
	#superclass : 'PmxAttributeSceneRudesheim',
	#category : 'Rudesheim-ScenePmx-Attributes',
	#package : 'Rudesheim-ScenePmx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
PmxNormalAttributeSceneRudesheim class >> read: aMikuSurfModel [
	^ self
		unmirrored:	aMikuSurfModel vertexData
		offset:	12.
]

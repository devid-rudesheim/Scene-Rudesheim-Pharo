Class {
	#name : 'PmxPositionAttributeSceneRudesheim',
	#superclass : 'PmxAttributeSceneRudesheim',
	#category : 'Rudesheim-ScenePmx-Attributes',
	#package : 'Rudesheim-ScenePmx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
PmxPositionAttributeSceneRudesheim class >> read: aMikuSurfModel [
	^ self
		unmirrored:	aMikuSurfModel vertexData
		offset:	0.
]

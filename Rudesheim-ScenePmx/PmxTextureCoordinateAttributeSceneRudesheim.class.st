Class {
	#name : 'PmxTextureCoordinateAttributeSceneRudesheim',
	#superclass : 'PmxAttributeSceneRudesheim',
	#category : 'Rudesheim-ScenePmx-Attributes',
	#package : 'Rudesheim-ScenePmx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
PmxTextureCoordinateAttributeSceneRudesheim class >> read: aMikuSurfModel [
	^ Rudesheim Scene Bytes
		columnOf:	aMikuSurfModel vertexData
		at:	25
		size:	8
		stride:	36.
]

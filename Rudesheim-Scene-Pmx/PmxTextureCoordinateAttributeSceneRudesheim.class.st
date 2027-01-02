"
The TextureCoordinate column of the vertices of a PMX file. PMX has no names for its attributes, so there is no key.
"
Class {
	#name : 'PmxTextureCoordinateAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TPmxRecordAttributeSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TPmxRecordAttributeSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Attributes',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
PmxTextureCoordinateAttributeSceneRudesheim class >> read: aVerticesScenePmxRudesheim [
	^ aVerticesScenePmxRudesheim textureCoordinates.
]

{ #category : 'accessing' }
PmxTextureCoordinateAttributeSceneRudesheim class >> recordSize [
	^ 8.
]

"
The Normal column of the vertices of a PMX file. PMX has no names for its attributes, so there is no key.
"
Class {
	#name : 'PmxNormalAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TPmxRecordAttributeSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TPmxRecordAttributeSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Attributes',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
PmxNormalAttributeSceneRudesheim class >> read: aVerticesScenePmxRudesheim [
	^ aVerticesScenePmxRudesheim normals.
]

{ #category : 'accessing' }
PmxNormalAttributeSceneRudesheim class >> recordSize [
	^ 12.
]

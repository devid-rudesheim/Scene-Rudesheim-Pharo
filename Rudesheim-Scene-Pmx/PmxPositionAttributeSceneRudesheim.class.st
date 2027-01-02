"
The Position column of the vertices of a PMX file. PMX has no names for its attributes, so there is no key.
"
Class {
	#name : 'PmxPositionAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TPmxRecordAttributeSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TPmxRecordAttributeSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Attributes',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
PmxPositionAttributeSceneRudesheim class >> read: aVerticesScenePmxRudesheim [
	^ aVerticesScenePmxRudesheim positions.
]

{ #category : 'accessing' }
PmxPositionAttributeSceneRudesheim class >> recordSize [
	^ 12.
]

"
A signed number of eight bytes.
"
Class {
	#name : 'LongPropertySceneFbxRudesheim',
	#superclass : 'Object',
	#traits : 'TNumberPropertySceneFbxRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TNumberPropertySceneFbxRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-Property',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Property'
}

{ #category : 'accessing' }
LongPropertySceneFbxRudesheim class >> code [
	^ $L.
]

{ #category : 'accessing' }
LongPropertySceneFbxRudesheim class >> arrayCode [
	^ $l.
]

{ #category : 'accessing' }
LongPropertySceneFbxRudesheim class >> byteSize [
	^ 8.
]

{ #category : 'reading' }
LongPropertySceneFbxRudesheim class >> valueIn: aByteArray
at: anOffsetInteger [
	^ aByteArray
		signedLongLongAt:	anOffsetInteger + 1.
]

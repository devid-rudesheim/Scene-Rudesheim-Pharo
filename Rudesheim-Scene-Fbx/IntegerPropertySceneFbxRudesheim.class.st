"
A signed number of four bytes.
"
Class {
	#name : 'IntegerPropertySceneFbxRudesheim',
	#superclass : 'Object',
	#traits : 'TNumberPropertySceneFbxRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TNumberPropertySceneFbxRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-Property',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Property'
}

{ #category : 'accessing' }
IntegerPropertySceneFbxRudesheim class >> code [
	^ $I.
]

{ #category : 'accessing' }
IntegerPropertySceneFbxRudesheim class >> arrayCode [
	^ $i.
]

{ #category : 'accessing' }
IntegerPropertySceneFbxRudesheim class >> byteSize [
	^ 4.
]

{ #category : 'reading' }
IntegerPropertySceneFbxRudesheim class >> valueIn: aByteArray
at: anOffsetInteger [
	^ aByteArray
		signedLongAt:	anOffsetInteger + 1.
]

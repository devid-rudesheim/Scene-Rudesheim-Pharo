"
A byte of an array.
"
Class {
	#name : 'BytePropertySceneFbxRudesheim',
	#superclass : 'Object',
	#traits : 'TNumberPropertySceneFbxRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TNumberPropertySceneFbxRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-Property',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Property'
}

{ #category : 'accessing' }
BytePropertySceneFbxRudesheim class >> arrayCode [
	^ $b.
]

{ #category : 'accessing' }
BytePropertySceneFbxRudesheim class >> byteSize [
	^ 1.
]

{ #category : 'reading' }
BytePropertySceneFbxRudesheim class >> valueIn: aByteArray
at: anOffsetInteger [
	^ aByteArray
		at:	anOffsetInteger + 1.
]

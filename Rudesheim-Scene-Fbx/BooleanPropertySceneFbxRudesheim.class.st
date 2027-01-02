"
A truth value in one byte.
"
Class {
	#name : 'BooleanPropertySceneFbxRudesheim',
	#superclass : 'Object',
	#traits : 'TNumberPropertySceneFbxRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TNumberPropertySceneFbxRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-Property',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Property'
}

{ #category : 'accessing' }
BooleanPropertySceneFbxRudesheim class >> code [
	^ $C.
]

{ #category : 'accessing' }
BooleanPropertySceneFbxRudesheim class >> byteSize [
	^ 1.
]

{ #category : 'reading' }
BooleanPropertySceneFbxRudesheim class >> valueIn: aByteArray
at: anOffsetInteger [
	^
	(
		aByteArray
			at:	anOffsetInteger + 1
	) ~= 0.
]

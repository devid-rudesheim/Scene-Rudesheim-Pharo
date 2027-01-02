"
A float of eight bytes.
"
Class {
	#name : 'DoublePropertySceneFbxRudesheim',
	#superclass : 'Object',
	#traits : 'TNumberPropertySceneFbxRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TNumberPropertySceneFbxRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-Property',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Property'
}

{ #category : 'accessing' }
DoublePropertySceneFbxRudesheim class >> code [
	^ $D.
]

{ #category : 'accessing' }
DoublePropertySceneFbxRudesheim class >> arrayCode [
	^ $d.
]

{ #category : 'accessing' }
DoublePropertySceneFbxRudesheim class >> byteSize [
	^ 8.
]

{ #category : 'reading' }
DoublePropertySceneFbxRudesheim class >> valueIn: aByteArray
at: anOffsetInteger [
	^ aByteArray
		doubleAt:	anOffsetInteger + 1.
]

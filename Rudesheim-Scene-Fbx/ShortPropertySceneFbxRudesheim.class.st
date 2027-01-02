"
A signed number of two bytes.
"
Class {
	#name : 'ShortPropertySceneFbxRudesheim',
	#superclass : 'NumberPropertySceneFbxRudesheim',
	#category : 'Rudesheim-Scene-Fbx-Property',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Property'
}

{ #category : 'accessing' }
ShortPropertySceneFbxRudesheim class >> code [
	^ $Y.
]

{ #category : 'accessing' }
ShortPropertySceneFbxRudesheim class >> byteSize [
	^ 2.
]

{ #category : 'reading' }
ShortPropertySceneFbxRudesheim class >> valueIn: aByteArray
at: anOffsetInteger [
	^ aByteArray
		signedShortAt:	anOffsetInteger + 1.
]

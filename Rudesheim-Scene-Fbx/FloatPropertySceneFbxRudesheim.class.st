"
A float of four bytes.
"
Class {
	#name : 'FloatPropertySceneFbxRudesheim',
	#superclass : 'NumberPropertySceneFbxRudesheim',
	#category : 'Rudesheim-Scene-Fbx-Property',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Property'
}

{ #category : 'accessing' }
FloatPropertySceneFbxRudesheim class >> code [
	^ $F.
]

{ #category : 'accessing' }
FloatPropertySceneFbxRudesheim class >> arrayCode [
	^ $f.
]

{ #category : 'accessing' }
FloatPropertySceneFbxRudesheim class >> byteSize [
	^ 4.
]

{ #category : 'reading' }
FloatPropertySceneFbxRudesheim class >> valueIn: aByteArray
at: anOffsetInteger [
	^ aByteArray
		float32AtOffset:	anOffsetInteger.
]

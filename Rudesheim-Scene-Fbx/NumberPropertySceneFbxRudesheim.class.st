"
A property type of a fixed width, little endian.
"
Class {
	#name : 'NumberPropertySceneFbxRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-Property',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Property'
}

{ #category : 'accessing' }
NumberPropertySceneFbxRudesheim class >> byteSize [
	^ self subclassResponsibility.
]

{ #category : 'reading' }
NumberPropertySceneFbxRudesheim class >> valueIn: aByteArray
at: anOffsetInteger [
	"anOffsetInteger counts from 0"
	^ self subclassResponsibility.
]

{ #category : 'reading' }
NumberPropertySceneFbxRudesheim class >> valueFrom: aDocumentSceneFbxRudesheim [
	^ self
		valueIn:
		(
			aDocumentSceneFbxRudesheim
				next:	self byteSize
		)
		at:	0.
]

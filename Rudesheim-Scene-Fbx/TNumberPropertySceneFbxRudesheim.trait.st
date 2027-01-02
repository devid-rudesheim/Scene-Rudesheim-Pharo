"
A property type of a fixed width, little endian.
"
Trait {
	#name : 'TNumberPropertySceneFbxRudesheim',
	#category : 'Rudesheim-Scene-Fbx-Property',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Property'
}

{ #category : 'accessing' }
TNumberPropertySceneFbxRudesheim classSide >> byteSize [
	^ self explicitRequirement.
]

{ #category : 'reading' }
TNumberPropertySceneFbxRudesheim classSide >> valueIn: aByteArray
at: anOffsetInteger [
	"anOffsetInteger counts from 0"
	^ self explicitRequirement.
]

{ #category : 'reading' }
TNumberPropertySceneFbxRudesheim classSide >> valueFrom: aDocumentSceneFbxRudesheim [
	^ self
		valueIn:
		(
			aDocumentSceneFbxRudesheim
				next:	self byteSize
		)
		at:	0.
]

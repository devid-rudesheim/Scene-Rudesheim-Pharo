"
Bytes with their length before them.
"
Class {
	#name : 'RawPropertySceneFbxRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-Property',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Property'
}

{ #category : 'accessing' }
RawPropertySceneFbxRudesheim class >> code [
	^ $R.
]

{ #category : 'reading' }
RawPropertySceneFbxRudesheim class >> valueFrom: aDocumentSceneFbxRudesheim [
	^ aDocumentSceneFbxRudesheim
		next:
		(
			aDocumentSceneFbxRudesheim
				nextUnsigned:	4
		).
]

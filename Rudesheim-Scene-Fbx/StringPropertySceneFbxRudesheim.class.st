"
A string with its length before it.
"
Class {
	#name : 'StringPropertySceneFbxRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-Property',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Property'
}

{ #category : 'accessing' }
StringPropertySceneFbxRudesheim class >> code [
	^ $S.
]

{ #category : 'reading' }
StringPropertySceneFbxRudesheim class >> valueFrom: aDocumentSceneFbxRudesheim [
	^
	(
		aDocumentSceneFbxRudesheim
			next:
			(
				aDocumentSceneFbxRudesheim
					nextUnsigned:	4
			)
	) asString.
]

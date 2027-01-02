"
Texture coordinate morphs are not read: passed over.
"
Class {
	#name : 'CoordinateElementScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
CoordinateElementScenePmxRudesheim class >> readFrom: aDocumentScenePmxRudesheim
into: aMorphScenePmxRudesheim [
	aDocumentScenePmxRudesheim nextVertexIndex.

	aDocumentScenePmxRudesheim
		skip:	16.
]

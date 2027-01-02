"
Moves a vertex.
"
Class {
	#name : 'VertexElementScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
VertexElementScenePmxRudesheim class >> readInto: aMorphScenePmxRudesheim
from: aDocumentScenePmxRudesheim [
	aMorphScenePmxRudesheim offsets
		add:
		{
			aDocumentScenePmxRudesheim nextVertexIndex
		} ,
		(
			aDocumentScenePmxRudesheim
				nextFloats:	3
		).
]

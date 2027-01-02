"
Moves a vertex.
"
Class {
	#name : 'VertexElementScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TReadWriteSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TReadWriteSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
VertexElementScenePmxRudesheim class >> read: aDocumentScenePmxRudesheim [
	^
	{
		aDocumentScenePmxRudesheim nextVertexIndex
	} ,
	(
		aDocumentScenePmxRudesheim
			nextFloats:	3
	).
]

{ #category : 'writing' }
VertexElementScenePmxRudesheim class >> write: anOffsetArray
to: aMorphScenePmxRudesheim [
	aMorphScenePmxRudesheim offsets
		add:	anOffsetArray.
]

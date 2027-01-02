"
BDEF2: two bones and the weight of the first.
"
Class {
	#name : 'PairDeformScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
PairDeformScenePmxRudesheim class >> readFrom: aDocumentScenePmxRudesheim
into: aVerticesScenePmxRudesheim
at: anIndexInteger [
	|
		bones
		weight
	|

	bones :=
	{
		aDocumentScenePmxRudesheim nextBoneIndex.
		aDocumentScenePmxRudesheim nextBoneIndex
	}.

	weight := aDocumentScenePmxRudesheim nextFloat.

	aVerticesScenePmxRudesheim
		bones:	bones
		weights:
		{
			weight.
			( 1 - weight )
		}
		at:	anIndexInteger.
]

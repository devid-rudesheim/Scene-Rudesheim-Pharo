"
BDEF2: two bones and the weight of the first.
"
Class {
	#name : 'PairDeformScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TPmxDeformSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TPmxDeformSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
PairDeformScenePmxRudesheim class >> read: aDocumentScenePmxRudesheim [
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

	^
	{
		bones.
		{
			weight.
			( 1 - weight )
		}
	}.
]

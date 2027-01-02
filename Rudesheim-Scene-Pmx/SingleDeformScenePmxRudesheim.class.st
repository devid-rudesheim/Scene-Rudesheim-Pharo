"
BDEF1: one bone.
"
Class {
	#name : 'SingleDeformScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TPmxDeformSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TPmxDeformSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
SingleDeformScenePmxRudesheim class >> read: aDocumentScenePmxRudesheim [
	^
	{
		{
			aDocumentScenePmxRudesheim nextBoneIndex
		}.
		#( 1.0 )
	}.
]

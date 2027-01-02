"
BDEF4 and QDEF: four bones and four weights.
"
Class {
	#name : 'QuadDeformScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TPmxDeformSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TPmxDeformSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
QuadDeformScenePmxRudesheim class >> read: aDocumentScenePmxRudesheim [
	^
	{
		#( 1 2 3 4 )
			collect:
			[ :each |
				aDocumentScenePmxRudesheim nextBoneIndex.
			].
		aDocumentScenePmxRudesheim
			nextFloats:	4
	}.
]

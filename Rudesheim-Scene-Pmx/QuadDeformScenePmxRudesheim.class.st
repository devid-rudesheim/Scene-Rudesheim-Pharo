"
BDEF4 and QDEF: four bones and four weights.
"
Class {
	#name : 'QuadDeformScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
QuadDeformScenePmxRudesheim class >> readFrom: aDocumentScenePmxRudesheim
into: aVerticesScenePmxRudesheim
at: anIndexInteger [
	aVerticesScenePmxRudesheim
		bones:
		(
			#( 1 2 3 4 )
				collect:
				[ :each |
					aDocumentScenePmxRudesheim nextBoneIndex.
				]
		)
		weights:
		(
			aDocumentScenePmxRudesheim
				nextFloats:	4
		)
		at:	anIndexInteger.
]

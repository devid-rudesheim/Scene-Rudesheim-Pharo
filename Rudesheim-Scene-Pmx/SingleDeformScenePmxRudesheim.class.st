"
BDEF1: one bone.
"
Class {
	#name : 'SingleDeformScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
SingleDeformScenePmxRudesheim class >> readFrom: aDocumentScenePmxRudesheim
into: aVerticesScenePmxRudesheim
at: anIndexInteger [
	aVerticesScenePmxRudesheim
		bones:
		{
			aDocumentScenePmxRudesheim nextBoneIndex
		}
		weights:	#( 1.0 )
		at:	anIndexInteger.
]

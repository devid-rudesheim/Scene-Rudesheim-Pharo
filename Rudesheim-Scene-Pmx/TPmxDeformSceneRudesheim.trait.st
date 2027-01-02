"
How a vertex follows bones. read: answers { bones. weights }, with whatever the kind adds after them.
"
Trait {
	#name : 'TPmxDeformSceneRudesheim',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
TPmxDeformSceneRudesheim classSide >> read: aDocumentScenePmxRudesheim [
	^ self explicitRequirement.
]

{ #category : 'writing' }
TPmxDeformSceneRudesheim classSide >> write: aDeformArray
to: aVerticesScenePmxRudesheim
at: anIndexInteger [
	aVerticesScenePmxRudesheim
		bones:	aDeformArray first
		weights:	aDeformArray second
		at:	anIndexInteger.
]

{ #category : 'reading' }
TPmxDeformSceneRudesheim classSide >> readFrom: aDocumentScenePmxRudesheim
into: aVerticesScenePmxRudesheim
at: anIndexInteger [
	self
		write:
		(
			self
				read:	aDocumentScenePmxRudesheim
		)
		to:	aVerticesScenePmxRudesheim
		at:	anIndexInteger.
]

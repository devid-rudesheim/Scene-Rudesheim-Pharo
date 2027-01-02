Extension { #name : 'LinkSceneVmdRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
LinkSceneVmdRudesheim class >> fromPmxDocument: aDocumentScenePmxRudesheim [
	^ self new
		setFromPmxDocument:	aDocumentScenePmxRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Pmx' }
LinkSceneVmdRudesheim >> setFromPmxDocument: aDocumentScenePmxRudesheim [
	bone := aDocumentScenePmxRudesheim nextBoneIndex.

	(
		aDocumentScenePmxRudesheim
			nextUnsigned:	1
	) = 1
		ifTrue:
		[
			lower :=
				aDocumentScenePmxRudesheim
					nextFloats:	3.

			upper :=
				aDocumentScenePmxRudesheim
					nextFloats:	3.
		].
]

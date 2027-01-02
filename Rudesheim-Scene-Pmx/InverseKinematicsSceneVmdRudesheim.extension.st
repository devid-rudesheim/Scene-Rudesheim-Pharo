Extension { #name : 'InverseKinematicsSceneVmdRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
InverseKinematicsSceneVmdRudesheim class >> fromPmxDocument: aDocumentScenePmxRudesheim [
	^ self new
		setFromPmxDocument:	aDocumentScenePmxRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Pmx' }
InverseKinematicsSceneVmdRudesheim >> setFromPmxDocument: aDocumentScenePmxRudesheim [
	|
		linkClass
	|

	linkClass := Rudesheim Scene Vmd Link.
	target := aDocumentScenePmxRudesheim nextBoneIndex.

	loopCount :=
		aDocumentScenePmxRudesheim
			nextSigned:	4.

	unitAngle := aDocumentScenePmxRudesheim nextFloat.

	links :=
		aDocumentScenePmxRudesheim
			nextCounted:
			[ :each |
				linkClass
					fromPmxDocument:	aDocumentScenePmxRudesheim.
			].
]

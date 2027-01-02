Extension { #name : 'SourcePartSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
SourcePartSceneRudesheim class >> fromPmxDocument: aDocumentScenePmxRudesheim [
	^ self new
		setFromPmxDocument:	aDocumentScenePmxRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Pmx' }
SourcePartSceneRudesheim >> setFromPmxDocument: aDocumentScenePmxRudesheim [
	|
		morphClass
		sceneNamespace
		vertices
	|

	sceneNamespace := Rudesheim Scene.
	morphClass := sceneNamespace Morph.
	vertices := aDocumentScenePmxRudesheim vertices.

	self
		writeAttributes:	sceneNamespace Attribute all
		reading:
		[ :each |
			each PMX
				read:	vertices.
		].

	indices := aDocumentScenePmxRudesheim indices.
	materials := aDocumentScenePmxRudesheim materials.

	morphs :=
		aDocumentScenePmxRudesheim morphs
			collect:
			[ :each |
				morphClass
					fromPmxMorph:	each.
			].

	edgeScales := vertices edgeScales.

	sphericalDeform :=
		sceneNamespace SphericalDeform
			fromPmxVertices:	vertices.
]

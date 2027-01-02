"
The vertices.
"
Class {
	#name : 'PmxVertexSectionSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TReadWriteSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TReadWriteSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
PmxVertexSectionSceneRudesheim class >> read: aDocumentScenePmxRudesheim [
	|
		count
		columns
		records
		deformTypes
		additionalSize
	|

	count :=
		aDocumentScenePmxRudesheim
			nextSigned:	4.

	columns :=
		Rudesheim Scene PMX Vertices
			count:	count.

	records :=
		Rudesheim Scene Attribute PMX geometric
			collect:	#PMX.

	deformTypes := columns deformTypes.
	additionalSize := 16 * aDocumentScenePmxRudesheim additionalCoordinateCount.

	0
		to:	count - 1
		do:
		[ :index |
			records
				do:
				[ :each |
					each
						write:
						(
							aDocumentScenePmxRudesheim
								next:	each recordSize
						)
						to:	columns
						at:	index.
				].

			aDocumentScenePmxRudesheim
				skip:	additionalSize.

			(
				deformTypes
					at:
					(
						aDocumentScenePmxRudesheim
							nextUnsigned:	1
					) + 1
			)
				readFrom:	aDocumentScenePmxRudesheim
				into:	columns
				at:	index.

			columns edgeScales
				replaceFrom:	index * 4 + 1
				to:	( index + 1 ) * 4
				with:
				(
					aDocumentScenePmxRudesheim
						next:	4
				)
				startingAt:	1.
		].

	^ columns.
]

{ #category : 'writing' }
PmxVertexSectionSceneRudesheim class >> write: aVerticesScenePmxRudesheim
to: aTargetDocumentScenePmxRudesheim [
	aTargetDocumentScenePmxRudesheim
		vertices:	aVerticesScenePmxRudesheim.
]

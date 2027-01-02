"
The rigid bodies, in file coordinates.
"
Class {
	#name : 'PmxBodySectionSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TReadWriteSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TReadWriteSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
PmxBodySectionSceneRudesheim class >> read: aDocumentScenePmxRudesheim [
	|
		count
		columns
		bytesClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.

	count :=
		aDocumentScenePmxRudesheim
			nextSigned:	4.

	columns :=
		sceneNamespace BodiesPhysics
			count:	count.

	0
		to:	count - 1
		do:
		[ :index |
			|
				row
				offset
			|

			row := index + 1.
			offset := index * 4.

			columns names
				at:	row
				put:	aDocumentScenePmxRudesheim nextText.

			aDocumentScenePmxRudesheim nextText.

			columns bones
				signedLongAt:	offset + 1
				put:
				(
					aDocumentScenePmxRudesheim
						nextSigned:	aDocumentScenePmxRudesheim boneIndexSize
				).

			columns groups
				at:	row
				put:
				(
					aDocumentScenePmxRudesheim
						nextUnsigned:	1
				).

			columns masks
				unsignedShortAt:	index * 2 + 1
				put:
				(
					aDocumentScenePmxRudesheim
						nextUnsigned:	2
				).

			columns shapes
				at:	row
				put:
				(
					aDocumentScenePmxRudesheim
						nextUnsigned:	1
				).

			{
				columns sizes.
				columns positions
			}
				do:
				[ :each |
					bytesClass
						floats:	each
						at:	index
						put:
						(
							aDocumentScenePmxRudesheim
								nextFloats:	3
						).
				].

			bytesClass
				floats:	columns rotations
				at:	index
				put:	aDocumentScenePmxRudesheim nextQuaternion.

			{
				columns masses.
				columns linearDampings.
				columns angularDampings.
				columns restitutions.
				columns frictions
			}
				do:
				[ :each |
					each
						float32AtOffset:	offset
						put:	aDocumentScenePmxRudesheim nextFloat.
				].

			columns modes
				at:	row
				put:
				(
					aDocumentScenePmxRudesheim
						nextUnsigned:	1
				).
		].

	^ columns.
]

{ #category : 'writing' }
PmxBodySectionSceneRudesheim class >> write: aBodiesPhysicsSceneRudesheim
to: aPhysicsReaderScenePmxRudesheim [
	aPhysicsReaderScenePmxRudesheim
		bodies:	aBodiesPhysicsSceneRudesheim.
]

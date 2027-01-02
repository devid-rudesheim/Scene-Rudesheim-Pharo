"
The joints, in file coordinates.
"
Class {
	#name : 'PmxJointSectionSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TReadWriteSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TReadWriteSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
PmxJointSectionSceneRudesheim class >> read: aDocumentScenePmxRudesheim [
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
		sceneNamespace JointsPhysics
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
			offset := index * 4 + 1.

			columns names
				at:	row
				put:	aDocumentScenePmxRudesheim nextText.

			aDocumentScenePmxRudesheim nextText.

			columns types
				at:	row
				put:
				(
					aDocumentScenePmxRudesheim
						nextUnsigned:	1
				).

			{
				columns bodiesA.
				columns bodiesB
			}
				do:
				[ :each |
					each
						signedLongAt:	offset
						put:
						(
							aDocumentScenePmxRudesheim
								nextSigned:	aDocumentScenePmxRudesheim rigidBodyIndexSize
						).
				].

			bytesClass
				floats:	columns positions
				at:	index
				put:
				(
					aDocumentScenePmxRudesheim
						nextFloats:	3
				).

			bytesClass
				floats:	columns rotations
				at:	index
				put:	aDocumentScenePmxRudesheim nextQuaternion.

			{
				columns translationLower.
				columns translationUpper.
				columns rotationLower.
				columns rotationUpper.
				columns translationSprings.
				columns rotationSprings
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
		].

	^ columns.
]

{ #category : 'writing' }
PmxJointSectionSceneRudesheim class >> write: aJointsPhysicsSceneRudesheim
to: aPhysicsReaderScenePmxRudesheim [
	aPhysicsReaderScenePmxRudesheim
		joints:	aJointsPhysicsSceneRudesheim.
]

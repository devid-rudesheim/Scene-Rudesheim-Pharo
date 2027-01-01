Extension { #name : 'BodiesPhysicsSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Fbx' }
BodiesPhysicsSceneRudesheim class >> fromFbxReader: aReaderSceneFbxRudesheim [
	|
		models
	|

	models := aReaderSceneFbxRudesheim collisionModels asArray.

	^
	(
		self
			count:	models size
	)
		setFromFbxReader:	aReaderSceneFbxRudesheim
		models:	models;
		yourself.
]

{ #category : '*Rudesheim-Scene-Fbx' }
BodiesPhysicsSceneRudesheim >> setFromFbxReader: aReaderSceneFbxRudesheim
models: anArray [
	"still boxes (shape 1, mode 0, no mass) on the first bone, which collide with every group; sizes are half extents"
	anArray
		doWithIndex:
		[ :each :index |
			|
				box
				lowest
				highest
				offset
			|

			box :=
				aReaderSceneFbxRudesheim
					boxOf:	each.

			lowest := box first.
			highest := box second.
			offset := ( index - 1 ) * 12.

			names
				at:	index
				put:	each objectName.

			shapes
				at:	index
				put:	1.

			masks
				unsignedShortAt:	( index - 1 ) * 2 + 1
				put:	65535.

			rotations
				float32AtOffset:	( index - 1 ) * 16 + 12
				put:	1.

			1
				to:	3
				do:
				[ :axis |
					sizes
						float32AtOffset:	offset + ( ( axis - 1 ) * 4 )
						put:
						(
							(
								highest
									at:	axis
							) -
							(
								lowest
									at:	axis
							)
						) asFloat / 2.

					positions
						float32AtOffset:	offset + ( ( axis - 1 ) * 4 )
						put:
						(
							(
								highest
									at:	axis
							) +
							(
								lowest
									at:	axis
							)
						) asFloat / 2.
				].
		].
]

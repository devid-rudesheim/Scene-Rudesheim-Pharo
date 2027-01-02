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
	|
		boxes
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.

	boxes :=
		anArray
			collect:
			[ :each |
				aReaderSceneFbxRudesheim
					boxOf:	each.
			].

	names :=
	(
		anArray
			collect:	#objectName
	) asArray.

	shapes :=
		ByteArray
			new:	anArray size
			withAll:	1.

	masks :=
		bytesClass
			bytesOfShorts:
			(
				anArray
					collect:
					[ :each |
						65535.
					]
			).

	rotations :=
		bytesClass
			bytesOfFloats:
			(
				anArray
					flatCollect:
					[ :each |
						#( 0 0 0 1 ).
					]
			).

	sizes :=
		bytesClass
			bytesOfFloats:
			(
				boxes
					flatCollect:
					[ :box |
						box second
							with:	box first
							collect:
							[ :highest :lowest |
								( highest - lowest ) asFloat / 2.
							].
					]
			).

	positions :=
		bytesClass
			bytesOfFloats:
			(
				boxes
					flatCollect:
					[ :box |
						box second
							with:	box first
							collect:
							[ :highest :lowest |
								( highest + lowest ) asFloat / 2.
							].
					]
			).
]

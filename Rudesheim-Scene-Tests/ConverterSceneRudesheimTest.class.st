Class {
	#name : 'ConverterSceneRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Scene-Tests-Convert',
	#package : 'Rudesheim-Scene-Tests',
	#tag : 'Convert'
}

{ #category : 'fixtures' }
ConverterSceneRudesheimTest >> triangleModel [
	|
		part
	|

	part :=
		SourcePartSceneRudesheim new
			positions:
			(
				BytesSceneRudesheim
					bytesOfFloats:	#( 0 0 1 1 0 1 0 1 1 )
			);
			normals:
			(
				BytesSceneRudesheim
					bytesOfFloats:	#( 0 0 1 0 0 1 0 0 1 )
			);
			textureCoordinates:
			(
				ByteArray
					new:	24
			);
			indices:
			(
				BytesSceneRudesheim
					bytesOfIntegers:	#( 0 1 2 )
			);
			materials:
			{
				MaterialSceneRudesheim new
					indexCount:	3;
					yourself
			};
			yourself.

	^ SourceModelSceneRudesheim new
		name:	'triangle';
		convention:
		(
			ConventionSceneRudesheim new
				unit:	0.5;
				basis:
				(
					AffineSceneRudesheim
						scaleX:	1
						y:	1
						z:	-1
				);
				yourself
		);
		parts:
		{
			part
		};
		yourself.
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testMirroredBasisMovesPointsAndSwapsWinding [
	|
		converted
	|

	converted :=
		ConverterSceneRudesheim
			convert:	self triangleModel.

	self
		assert:
		(
			BytesSceneRudesheim
				floats:	converted vertices positions
				at:	1
				size:	3
		)
		equals:	#( 0.5 0.0 -0.5 ).

	self
		assert:
		(
			(
				0
					to:	2
			)
				collect:
				[ :each |
					converted indices
						unsignedLongAt:	each * 4 + 1.
				]
		) asArray
		equals:	#( 0 2 1 ).

	self
		assert:
		(
			ValidatorSceneRudesheim
				reversedFaceRatio:	converted
		)
		equals:	0.
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testWrongWindingIsRejected [
	|
		model
	|

	model := self triangleModel.

	model convention
		isFrontClockwise:	true.

	self
		should:
		[
			ValidatorSceneRudesheim
				validate:
				(
					ConverterSceneRudesheim
						convert:	model
				).
		]
		raise:	Error.
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testIndexOutOfRangeIsRejected [
	|
		model
	|

	model := self triangleModel.

	model parts first
		indices:
		(
			BytesSceneRudesheim
				bytesOfIntegers:	#( 0 1 3 )
		).

	self
		should:
		[
			ValidatorSceneRudesheim
				validate:
				(
					ConverterSceneRudesheim
						convert:	model
				).
		]
		raise:	Error.
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testAxisChangeOfQuaternionMatchesMatrices [
	|
		rotation
		basis
		expected
		actual
	|

	rotation :=
		QuaternionSceneRudesheim
			normalized:	#( 0.3 -0.5 0.2 0.7 ).

	basis :=
		AffineSceneRudesheim
			rows:	#( 1 0 0 0 0 0 1 0 0 -1 0 0 ).

	expected :=
	(
		basis
			composedWith:
			(
				rotation
					asAffineWithTranslation:	#( 0 0 0 )
			)
	)
		composedWith:	basis inverse.

	actual :=
	(
		rotation
			changedBy:	basis
	)
		asAffineWithTranslation:	#( 0 0 0 ).

	actual rows
		with:	expected rows
		do:
		[ :found :wanted |
			self
				assert:	( found - wanted ) abs < 1.0e-9.
		].

	(
		QuaternionSceneRudesheim
			rotationOf:	actual
	) asArray
		with:
		(
			rotation
				changedBy:	basis
		) asArray
		do:
		[ :found :wanted |
			self
				assert:	( found - wanted ) abs < 1.0e-9.
		].
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testStoreKeepsSharedTexture [
	|
		catalog
		texture
		directory
	|

	texture :=
		TextureSceneRudesheim new
			extent:	1 @ 1;
			pixels:	#[1 2 3 4];
			yourself.

	catalog := CatalogSceneRudesheim new.

	#( 'first' 'second' )
		do:
		[ :name |
			|
				model
			|

			model := self triangleModel.

			model
				name:	name.

			model parts first materials first
				baseTextures:
				{
					texture copy
				}.

			catalog
				add:
				(
					ConverterSceneRudesheim
						convert:	model
				).
		].

	directory := FileLocator temp asFileReference / ( 'scene-store-test-' , UUID new asString36 ).
	[
		(
			StoreSceneRudesheim
				onPath:	directory
		)
			write:	catalog.

		(
			StoreSceneRudesheim
				onPath:	directory
		)
			readDo:
			[ :stored |
				self
					assert:
					(
						stored
							graphicsModelNamed:	'first'
					) materials first baseTextures first yourself
					identicalTo:
					(
						stored
							graphicsModelNamed:	'second'
					) materials first baseTextures first yourself.

				self
					assert:
					(
						stored
							graphicsModelNamed:	'first'
					) textures size
					equals:	1.
			].
	]
		ensure:
		[
			directory ensureDeleteAll.
		].
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testEachAttributeWritesAndReadsItsOwnSlot [
	|
		part
		vertices
	|

	part := SourcePartSceneRudesheim new.
	vertices := VerticesSceneRudesheim new.

	Rudesheim Scene Attribute all
		doWithIndex:
		[ :each :index |
			each SourcePart
				write:
				(
					ByteArray
						new:	12
						withAll:	index
				)
				to:	part.

			each Vertices
				write:
				(
					ByteArray
						new:	12
						withAll:	index
				)
				to:	vertices.
		].

	Rudesheim Scene Attribute all
		doWithIndex:
		[ :each :index |
			self
				assert:
				(
					each SourcePart
						read:	part
				)
				equals:
				(
					ByteArray
						new:	12
						withAll:	index
				).

			self
				assert:
				(
					each Vertices
						read:	vertices
				)
				equals:
				(
					ByteArray
						new:	12
						withAll:	index
				).
		].
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testMissingTextureCoordinatesBecomeZeros [
	|
		part
	|

	part :=
		SourcePartSceneRudesheim new
			positions:
			(
				ByteArray
					new:	36
			);
			yourself.

	Rudesheim Scene Attribute TextureCoordinate SourcePart
		write:	ByteArray new
		to:	part.

	self
		assert:	part textureCoordinates
		equals:
		(
			ByteArray
				new:	24
		).
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testJointsKeepTheirLocalAxesUnderAnyBasis [
	"rotation, sizes and limits: the converted frame, applied to the mirrored local vector, is the world vector moved by the basis"
	|
		rotation
		local
	|

	rotation :=
		QuaternionSceneRudesheim
			normalized:	#( 0.3 -0.5 0.2 0.7 ).

	local := #( 0.4 1.1 -0.7 ).

	{
		AffineSceneRudesheim identity.
		AffineSceneRudesheim
			scaleX:	1
			y:	1
			z:	-1.
		AffineSceneRudesheim
			rows:	#( 1 0 0 0 0 0 1 0 0 -1 0 0 ).
		AffineSceneRudesheim
			rows:	#( 1 0 0 0 0 0 1 0 0 1 0 0 )
	}
		do:
		[ :basis |
			|
				physics
				converted
				mirrored
				expected
				found
			|

			physics :=
				PhysicsConverterSceneRudesheim
					on:
					(
						ConventionSceneRudesheim new
							basis:	basis;
							yourself
					).

			converted :=
				QuaternionSceneRudesheim
					normalized:
					(
						BytesSceneRudesheim
							floats:
							(
								physics
									rotations:
									(
										BytesSceneRudesheim
											bytesOfFloats:	rotation asArray
									)
							)
							at:	0
							size:	4
					).

			mirrored :=
			{
				local first.
				local second.
				( local third * physics mirrorSign )
			}.

			expected :=
				basis
					transformVector:
					(
						rotation
							rotate:	local
					).

			found :=
				converted
					rotate:	mirrored.

			found
				with:	expected
				do:
				[ :mine :theirs |
					self
						assert:	( mine - theirs ) abs < 1.0e-5.
				].
		].
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testJointLimitsAreMirroredAndSwapped [
	|
		physics
		bytes
		joints
	|

	physics :=
		PhysicsConverterSceneRudesheim
			on:
			(
				ConventionSceneRudesheim new
					unit:	0.5;
					basis:
					(
						AffineSceneRudesheim
							scaleX:	1
							y:	1
							z:	-1
					);
					yourself
			).

	bytes :=
	[ :values |
		BytesSceneRudesheim
			bytesOfFloats:	values.
	].

	joints :=
		physics
			joints:
			(
				JointsPhysicsSceneRudesheim new
					translationLower:
					(
						bytes
							value:	#( 1 2 3 )
					);
					translationUpper:
					(
						bytes
							value:	#( 4 5 6 )
					);
					rotationLower:
					(
						bytes
							value:	#( 1 2 3 )
					);
					rotationUpper:
					(
						bytes
							value:	#( 4 5 6 )
					);
					yourself
			).

	self
		assert:
		(
			BytesSceneRudesheim
				floats:	joints translationLower
				at:	0
				size:	3
		)
		equals:	#( 0.5 1.0 -3.0 ).

	self
		assert:
		(
			BytesSceneRudesheim
				floats:	joints translationUpper
				at:	0
				size:	3
		)
		equals:	#( 2.0 2.5 -1.5 ).

	self
		assert:
		(
			BytesSceneRudesheim
				floats:	joints rotationLower
				at:	0
				size:	3
		)
		equals:	#( -4.0 -5.0 3.0 ).

	self
		assert:
		(
			BytesSceneRudesheim
				floats:	joints rotationUpper
				at:	0
				size:	3
		)
		equals:	#( -1.0 -2.0 6.0 ).
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testEdgeScalesAndSphericalDeformFollowTheVertices [
	|
		model
		plain
		converted
	|

	model := self triangleModel.
	plain := self triangleModel parts first.

	model parts first
		edgeScales:
		(
			BytesSceneRudesheim
				bytesOfFloats:	#( 0 0.5 1 )
		);
		sphericalDeform:
		(
			SphericalDeformSceneRudesheim new
				vertexIndices:
				(
					BytesSceneRudesheim
						bytesOfIntegers:	#( 2 )
				);
				parameters:
				(
					BytesSceneRudesheim
						bytesOfFloats:	#( 0 0 1 0 0 2 0 0 4 )
				);
				yourself
		).

	model
		parts:
		{
			plain.
			model parts first
		}.

	converted :=
		ConverterSceneRudesheim
			convert:	model.

	self
		assert:
		(
			(
				0
					to:	5
			)
				collect:
				[ :each |
					converted vertices edgeScales
						float32AtOffset:	each * 4.
				]
		) asArray
		equals:	#( 1.0 1.0 1.0 0.0 0.5 1.0 ).

	self
		assert:
		(
			converted vertices sphericalDeform vertexIndices
				unsignedLongAt:	1
		)
		equals:	5.

	self
		assert:
		(
			BytesSceneRudesheim
				floats:	converted vertices sphericalDeform parameters
				at:	2
				size:	3
		)
		equals:	#( 0.0 0.0 -2.0 ).
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testMorphNormalDeltasAreTurnedButNotScaled [
	|
		model
		morph
	|

	model := self triangleModel.

	model parts first
		morphs:
		{
			MorphSceneRudesheim new
				name:	'smile';
				vertexIndices:
				(
					BytesSceneRudesheim
						bytesOfIntegers:	#( 1 )
				);
				deltas:
				(
					BytesSceneRudesheim
						bytesOfFloats:	#( 0 0 1 )
				);
				normalDeltas:
				(
					BytesSceneRudesheim
						bytesOfFloats:	#( 0 0 1 )
				);
				yourself
		}.

	morph :=
	(
		ConverterSceneRudesheim
			convert:	model
	) morphs
		at:	'smile'.

	self
		assert:
		(
			BytesSceneRudesheim
				floats:	morph deltas
				at:	0
				size:	3
		)
		equals:	#( 0.0 0.0 -0.5 ).

	self
		assert:
		(
			BytesSceneRudesheim
				floats:	morph normalDeltas
				at:	0
				size:	3
		)
		equals:	#( 0.0 0.0 -1.0 ).
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testSparseAccessorReplacesValues [
	"two scalars over zeros: indices 1 and 3 as bytes, values 5.0 and 7.0"
	|
		bytes
		document
	|

	bytes :=
		#[1 3 0 0] ,
		(
			BytesSceneRudesheim
				bytesOfFloats:	#( 5 7 )
		).

	document :=
		DocumentSceneGltfRudesheim new
			binaryChunk:	bytes;
			json:
			(
				DocumentSceneGltfRudesheim
					parse:	'{"buffers":[{"byteLength":12}],"bufferViews":[{"buffer":0,"byteLength":2},{"buffer":0,"byteOffset":4,"byteLength":8}],"accessors":[{"componentType":5126,"type":"SCALAR","count":4,"sparse":{"count":2,"indices":{"bufferView":0,"componentType":5121},"values":{"bufferView":1}}}]}' utf8Encoded
			);
			yourself.

	self
		assert:
		(
			document
				valuesOfAccessor:	0
		)
		equals:	#( 0 5.0 0 7.0 ).
]

{ #category : 'fixtures' }
ConverterSceneRudesheimTest >> mixedModel [
	"an unskinned triangle followed by one skinned to the arm"
	|
		model
		skinned
	|

	skinned := self triangleModel parts first.

	skinned
		jointIndices:
		(
			ByteArray
				new:	24
		);
		jointWeights:
		(
			BytesSceneRudesheim
				bytesOfFloats:	#( 1 0 0 0 1 0 0 0 1 0 0 0 )
		).

	model := self triangleModel.

	model
		bones:
		{
			SourceBoneSceneRudesheim new
				name:	'arm';
				yourself
		};
		parts:
		{
			model parts first.
			skinned
		}.

	^ model.
]

{ #category : 'helpers' }
ConverterSceneRudesheimTest >> jointNamesOf: aGraphicsModelSceneRudesheim [
	"for each vertex, the name of the bone of its first influence"
	|
		skeleton
		names
	|

	skeleton := aGraphicsModelSceneRudesheim skeleton.
	names := Dictionary new.

	skeleton names
		doWithIndex:
		[ :each :index |
			names
				at:
				(
					skeleton jointSlots
						signedLongAt:	( index - 1 ) * 4 + 1
				)
				put:	each.
		].

	^
	(
		0
			to:	aGraphicsModelSceneRudesheim vertices count - 1
	) asArray
		collect:
		[ :each |
			names
				at:
				(
					aGraphicsModelSceneRudesheim vertices jointIndices
						unsignedShortAt:	each * 8 + 1
				).
		].
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testUnskinnedPartsAreBoundToOneBone [
	|
		converted
	|

	converted :=
		ConverterSceneRudesheim
			convert:	self mixedModel.

	self
		assert:	converted vertices jointWeights size
		equals:	6 * 16.

	self
		assert:
		(
			self
				jointNamesOf:	converted
		)
		equals:	#( 'modelRoot' 'modelRoot' 'modelRoot' 'arm' 'arm' 'arm' ).

	ValidatorSceneRudesheim
		validate:	converted.
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testModelWithoutBonesGetsOne [
	|
		converted
	|

	converted :=
		ConverterSceneRudesheim
			convert:	self triangleModel.

	self
		assert:	converted skeleton names asArray
		equals:	#( 'modelRoot' ).

	self
		assert:	converted skeleton jointCount
		equals:	1.

	self
		assert:
		(
			BytesSceneRudesheim
				floats:	converted vertices jointWeights
				at:	2
				size:	4
		)
		equals:	#( 1.0 0.0 0.0 0.0 ).
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testAddedBoneDoesNotTakeAUsedName [
	|
		model
	|

	model := self mixedModel.

	model bones first
		name:	'modelRoot'.

	self
		assert:
		(
			ConverterSceneRudesheim
				convert:	model
		) skeleton names asArray
		equals:	#( 'modelRoot' 'modelRoot2' ).
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testMissingWeightsAreRejected [
	|
		converted
	|

	converted :=
		ConverterSceneRudesheim
			convert:	self triangleModel.

	converted vertices
		jointWeights:	ByteArray new.

	self
		should:
		[
			ValidatorSceneRudesheim
				validate:	converted.
		]
		raise:	Error.
]

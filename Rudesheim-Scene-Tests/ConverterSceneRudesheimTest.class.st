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
		bytesClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.

	part :=
		sceneNamespace SourcePart new
			positions:
			(
				bytesClass
					bytesOfFloats:	#( 0 0 1 1 0 1 0 1 1 )
			);
			normals:
			(
				bytesClass
					bytesOfFloats:	#( 0 0 1 0 0 1 0 0 1 )
			);
			textureCoordinates:
			(
				ByteArray
					new:	24
			);
			indices:
			(
				bytesClass
					bytesOfIntegers:	#( 0 1 2 )
			);
			materials:
			{
				sceneNamespace Material new
					indexCount:	3;
					yourself
			};
			yourself.

	^ sceneNamespace SourceModel new
		name:	'triangle';
		convention:
		(
			sceneNamespace Convention new
				unit:	0.5;
				basis:
				(
					sceneNamespace Affine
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
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	converted :=
		sceneNamespace Converter
			convert:	self triangleModel.

	self
		assert:
		(
			sceneNamespace Bytes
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
			sceneNamespace Validator
				reversedFaceRatio:	converted
		)
		equals:	0.
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testWrongWindingIsRejected [
	|
		model
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	model := self triangleModel.

	model convention
		isFrontClockwise:	true.

	self
		should:
		[
			sceneNamespace Validator
				validate:
				(
					sceneNamespace Converter
						convert:	model
				).
		]
		raise:	Error.
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testIndexOutOfRangeIsRejected [
	|
		model
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	model := self triangleModel.

	model parts first
		indices:
		(
			sceneNamespace Bytes
				bytesOfIntegers:	#( 0 1 3 )
		).

	self
		should:
		[
			sceneNamespace Validator
				validate:
				(
					sceneNamespace Converter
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
		quaternionClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	quaternionClass := sceneNamespace Quaternion.

	rotation :=
		quaternionClass
			normalized:	#( 0.3 -0.5 0.2 0.7 ).

	basis :=
		sceneNamespace Affine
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
		quaternionClass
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
		converterClass
		sceneNamespace
		storeClass
	|

	sceneNamespace := Rudesheim Scene.
	converterClass := sceneNamespace Converter.
	storeClass := sceneNamespace Store.

	texture :=
		sceneNamespace Texture new
			extent:	1 @ 1;
			pixels:	#[1 2 3 4];
			yourself.

	catalog := sceneNamespace Catalog new.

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
					converterClass
						convert:	model
				).
		].

	directory := FileLocator temp asFileReference / ( 'scene-store-test-' , UUID new asString36 ).
	[
		(
			storeClass
				onPath:	directory
		)
			write:	catalog.

		(
			storeClass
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
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	part := sceneNamespace SourcePart new.
	vertices := sceneNamespace Vertices new.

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
		Rudesheim Scene SourcePart new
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
		affineClass
		bytesClass
		conventionClass
		physicsConverterClass
		quaternionClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	affineClass := sceneNamespace Affine.
	bytesClass := sceneNamespace Bytes.
	conventionClass := sceneNamespace Convention.
	physicsConverterClass := sceneNamespace PhysicsConverter.
	quaternionClass := sceneNamespace Quaternion.

	rotation :=
		quaternionClass
			normalized:	#( 0.3 -0.5 0.2 0.7 ).

	local := #( 0.4 1.1 -0.7 ).

	{
		affineClass identity.
		affineClass
			scaleX:	1
			y:	1
			z:	-1.
		affineClass
			rows:	#( 1 0 0 0 0 0 1 0 0 -1 0 0 ).
		affineClass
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
				physicsConverterClass
					on:
					(
						conventionClass new
							basis:	basis;
							yourself
					).

			converted :=
				quaternionClass
					normalized:
					(
						bytesClass
							floats:
							(
								physics
									rotations:
									(
										bytesClass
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
		bytesClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.

	physics :=
		sceneNamespace PhysicsConverter
			on:
			(
				sceneNamespace Convention new
					unit:	0.5;
					basis:
					(
						sceneNamespace Affine
							scaleX:	1
							y:	1
							z:	-1
					);
					yourself
			).

	bytes :=
	[ :values |
		bytesClass
			bytesOfFloats:	values.
	].

	joints :=
		physics
			joints:
			(
				sceneNamespace JointsPhysics new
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
			bytesClass
				floats:	joints translationLower
				at:	0
				size:	3
		)
		equals:	#( 0.5 1.0 -3.0 ).

	self
		assert:
		(
			bytesClass
				floats:	joints translationUpper
				at:	0
				size:	3
		)
		equals:	#( 2.0 2.5 -1.5 ).

	self
		assert:
		(
			bytesClass
				floats:	joints rotationLower
				at:	0
				size:	3
		)
		equals:	#( -4.0 -5.0 3.0 ).

	self
		assert:
		(
			bytesClass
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
		bytesClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.
	model := self triangleModel.
	plain := self triangleModel parts first.

	model parts first
		edgeScales:
		(
			bytesClass
				bytesOfFloats:	#( 0 0.5 1 )
		);
		sphericalDeform:
		(
			sceneNamespace SphericalDeform new
				vertexIndices:
				(
					bytesClass
						bytesOfIntegers:	#( 2 )
				);
				parameters:
				(
					bytesClass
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
		sceneNamespace Converter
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
			bytesClass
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
		bytesClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.
	model := self triangleModel.

	model parts first
		morphs:
		{
			sceneNamespace Morph new
				name:	'smile';
				vertexIndices:
				(
					bytesClass
						bytesOfIntegers:	#( 1 )
				);
				deltas:
				(
					bytesClass
						bytesOfFloats:	#( 0 0 1 )
				);
				normalDeltas:
				(
					bytesClass
						bytesOfFloats:	#( 0 0 1 )
				);
				yourself
		}.

	morph :=
	(
		sceneNamespace Converter
			convert:	model
	) morphs
		at:	'smile'.

	self
		assert:
		(
			bytesClass
				floats:	morph deltas
				at:	0
				size:	3
		)
		equals:	#( 0.0 0.0 -0.5 ).

	self
		assert:
		(
			bytesClass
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
		documentGltfClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	documentGltfClass := sceneNamespace Gltf Document.

	bytes :=
		#[1 3 0 0] ,
		(
			sceneNamespace Bytes
				bytesOfFloats:	#( 5 7 )
		).

	document :=
		documentGltfClass new
			binaryChunk:	bytes;
			json:
			(
				documentGltfClass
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
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	skinned := self triangleModel parts first.

	skinned
		jointIndices:
		(
			ByteArray
				new:	24
		);
		jointWeights:
		(
			sceneNamespace Bytes
				bytesOfFloats:	#( 1 0 0 0 1 0 0 0 1 0 0 0 )
		).

	model := self triangleModel.

	model
		bones:
		{
			sceneNamespace SourceBone new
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
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	converted :=
		sceneNamespace Converter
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

	sceneNamespace Validator
		validate:	converted.
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testModelWithoutBonesGetsOne [
	|
		converted
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	converted :=
		sceneNamespace Converter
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
			sceneNamespace Bytes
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
			Rudesheim Scene Converter
				convert:	model
		) skeleton names asArray
		equals:	#( 'modelRoot' 'modelRoot2' ).
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testMissingWeightsAreRejected [
	|
		converted
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	converted :=
		sceneNamespace Converter
			convert:	self triangleModel.

	converted vertices
		jointWeights:	ByteArray new.

	self
		should:
		[
			sceneNamespace Validator
				validate:	converted.
		]
		raise:	Error.
]

Class {
	#name : 'GltfSceneRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Scene-Tests',
	#package : 'Rudesheim-Scene-Tests'
}

{ #category : 'private' }
GltfSceneRudesheimTest >> sourceModel [
	"one pictured triangle under a node that is scaled by 2, turned a quarter about z and moved to 1 2 3"
	|
		folder
		bytes
		form
	|

	folder := FileLocator temp asFileReference / 'rudesheim-scene-gltf-test'.
	folder ensureDeleteAll.
	folder ensureCreateDirectory.

	bytes :=
		ByteArray
			new:	80.

	#( 0.0 0.0 0.0 1.0 0.0 0.0 0.0 1.0 0.0 0.0 0.0 1.0 0.0 0.0 1.0 0.0 0.0 1.0 )
		doWithIndex:
		[ :each :index |
			bytes
				float32AtOffset:	( index - 1 ) * 4
				put:	each.
		].

	#( 0 1 2 )
		doWithIndex:
		[ :each :index |
			bytes
				unsignedShortAt:	73 + ( ( index - 1 ) * 2 )
				put:	each.
		].

	folder / 'shape.bin'
		binaryWriteStreamDo:
		[ :stream |
			stream
				nextPutAll:	bytes.
		].

	form :=
		Form
			extent:	2 @ 2
			depth:	32.

	form
		fillColor:	Color red.

	PNGReadWriter
		putForm:	form
		onFileNamed:	( folder / 'red.png' ) fullName.

	folder / 'shape.gltf'
		writeStreamDo:
		[ :stream |
			stream
				nextPutAll:	'{"asset":{"version":"2.0"},"scene":0,"scenes":[{"nodes":[0]}],
"nodes":[{"mesh":0,"translation":[1,2,3],"rotation":[0,0,0.7071067811865476,0.7071067811865476],"scale":[2,2,2]}],
"meshes":[{"primitives":[{"attributes":{"POSITION":0,"NORMAL":2},"indices":1,"material":0}]}],
"materials":[{"name":"paint","pbrMetallicRoughness":{"baseColorTexture":{"index":0}}}],
"textures":[{"source":0}],"images":[{"uri":"red.png"}],
"buffers":[{"uri":"shape.bin","byteLength":80}],
"bufferViews":[{"buffer":0,"byteOffset":0,"byteLength":36},{"buffer":0,"byteOffset":72,"byteLength":6},{"buffer":0,"byteOffset":36,"byteLength":36}],
"accessors":[{"bufferView":0,"componentType":5126,"count":3,"type":"VEC3"},{"bufferView":1,"componentType":5123,"count":3,"type":"SCALAR"},{"bufferView":2,"componentType":5126,"count":3,"type":"VEC3"}]}'.
		].

	^
	(
		Rudesheim Scene Reader
			for:	folder / 'shape.gltf'
	)
		read:	folder / 'shape.gltf'
		entry:	Rudesheim Scene ManifestEntry new.
]

{ #category : 'tests' }
GltfSceneRudesheimTest >> testReadsAPlacedTriangle [
	|
		sourceModel
		part
	|

	sourceModel := self sourceModel.

	self
		assert:	sourceModel parts size
		equals:	1.

	self
		assert:	sourceModel bones size
		equals:	0.

	self
		assert:	sourceModel bodies names size
		equals:	0.

	part := sourceModel parts first.

	self
		assert:	part vertexCount
		equals:	3.

	self
		assert:	part materials first name
		equals:	'paint'.

	self
		assert:	part materials first baseTextures size
		equals:	1.

	(
		part placement
			transformPoint:	#( 1 0 0 )
	)
		with:	#( 1 4 3 )
		do:
		[ :found :wanted |
			self
				assert:	( found - wanted ) abs < 1.0e-6.
		].
]

{ #category : 'private' }
GltfSceneRudesheimTest >> motionErrorWithInterpolation: aString [
	"reads an animation that moves a node outside any skeleton and answers what the reader says"
	|
		folder
		bytes
		file
	|

	folder := FileLocator temp asFileReference / ( 'rudesheim-scene-gltf-test-' , UUID new asString36 ).
	folder ensureCreateDirectory.

	"two times and two translations"
	bytes := ByteArray new: 32.
	#( 0.0 1.0 0.0 0.0 0.0 1.0 0.0 0.0 )
		doWithIndex: [ :each :index | bytes float32AtOffset: ( index - 1 ) * 4 put: each. ].
	folder / 'move.bin' binaryWriteStreamDo: [ :stream | stream nextPutAll: bytes. ].

	file := folder / 'move.gltf'.

	file
		writeStreamDo:
		[ :stream |
			stream
				nextPutAll: '{"asset":{"version":"2.0"},"nodes":[{}],
"buffers":[{"uri":"move.bin","byteLength":32}],
"bufferViews":[{"buffer":0,"byteOffset":0,"byteLength":8},{"buffer":0,"byteOffset":8,"byteLength":24}],
"accessors":[{"bufferView":0,"componentType":5126,"count":2,"type":"SCALAR"},{"bufferView":1,"componentType":5126,"count":2,"type":"VEC3"}],
"animations":[{"channels":[{"sampler":0,"target":{"node":0,"path":"translation"}}],
"samplers":[{"input":0,"output":1,"interpolation":"' , aString , '"}]}]}'.
		].

	^ [
		[
			( Rudesheim Scene Reader for: file )
				readMotion: file
				entry: Rudesheim Scene ManifestMotionEntry new.
			'no error'.
		]
			on: Error
			do: [ :error | error messageText. ].
	]
		ensure: [ folder ensureDeleteAll. ].
]

{ #category : 'tests' }
GltfSceneRudesheimTest >> testMotionOutsideTheSkeletonIsRejected [
	self
		assert:
		(
			self
				motionErrorWithInterpolation:	'LINEAR'
		)
		equals:	'an animation moves a node outside the skeleton: 0'.
]

{ #category : 'private' }
GltfSceneRudesheimTest >> document: aJsonString
floats: aNumberArray [
	"a glTF file made of aJsonString with aNumberArray in its one buffer"
	|
		folder
		bytes
		file
	|

	folder := FileLocator temp asFileReference / ( 'rudesheim-scene-gltf-test-' , UUID new asString36 ).
	folder ensureCreateDirectory.

	bytes :=
		ByteArray
			new:	aNumberArray size * 4.

	aNumberArray
		doWithIndex:
		[ :each :index |
			bytes
				float32AtOffset:	( index - 1 ) * 4
				put:	each.
		].

	folder / 'data.bin'
		binaryWriteStreamDo:
		[ :stream |
			stream
				nextPutAll:	bytes.
		].

	file := folder / 'test.gltf'.

	file
		writeStreamDo:
		[ :stream |
			stream
				nextPutAll:	aJsonString.
		].

	^ Rudesheim Scene Gltf Document
		onFile:	file.
]

{ #category : 'tests' }
GltfSceneRudesheimTest >> testCubicSplineFollowsItsTangents [
	"one joint moved from 0 to 10 along x with flat tangents: half way is 5, a quarter is 1.5625"
	|
		document
		channel
	|

	document :=
		self
			document:	'{"asset":{"version":"2.0"},
"buffers":[{"uri":"data.bin","byteLength":80}],
"bufferViews":[{"buffer":0,"byteOffset":0,"byteLength":8},{"buffer":0,"byteOffset":8,"byteLength":72}],
"accessors":[{"bufferView":0,"componentType":5126,"count":2,"type":"SCALAR"},{"bufferView":1,"componentType":5126,"count":6,"type":"VEC3"}]}'
			floats:	#( 0 2 ) , #( 0 0 0 0 0 0 0 0 0 ) , #( 0 0 0 10 0 0 0 0 0 ).

	channel :=
		Rudesheim Scene Gltf Channel
			of:
			{
				'target' ->
				{
					( 'node' -> 0 ).
					( 'path' -> 'translation' )
				} asDictionary
			} asDictionary
			sampler:
			{
				( 'input' -> 0 ).
				( 'output' -> 1 ).
				( 'interpolation' -> 'CUBICSPLINE' )
			} asDictionary
			in:	document.

	self
		assert:
		(
			channel
				valueAt:	1
		) first
		closeTo:	5.

	self
		assert:
		(
			channel
				valueAt:	0.5
		) first
		closeTo:	1.5625.

	self
		assert:
		(
			channel
				valueAt:	0
		) first
		closeTo:	0.

	self
		assert:
		(
			channel
				valueAt:	3
		) first
		closeTo:	10.
]

{ #category : 'tests' }
GltfSceneRudesheimTest >> testOcclusionAndSurfacePicturesAreJoined [
	|
		textureClass
		occlusion
		surface
		joined
	|

	textureClass := Rudesheim Scene Texture.

	occlusion :=
		textureClass
			extent:	1 @ 1
			pixels:	#[10 20 30 255]
			isClamped:	false
			isMipmapped:	true.

	surface :=
		textureClass
			extent:	1 @ 1
			pixels:	#[40 50 60 255]
			isClamped:	false
			isMipmapped:	true.

	joined :=
	(
		Rudesheim Scene Gltf OrmTexture
			occlusions:
			{
				occlusion
			}
			metallicRoughnesses:
			{
				surface
			}
	) asTextureSceneRudesheim.

	self
		assert:	joined pixels
		equals:	#[10 50 60 255].

	joined :=
	(
		Rudesheim Scene Gltf OrmTexture
			occlusions:	#(  )
			metallicRoughnesses:
			{
				surface
			}
	) asTextureSceneRudesheim.

	self
		assert:	joined pixels
		equals:	#[255 50 60 255].
]

{ #category : 'tests' }
GltfSceneRudesheimTest >> testBonesOfTwoSkinsFollowEachOther [
	|
		reader
		skin
	|

	reader := Rudesheim Scene Gltf Reader new.

	reader
		document:
		(
			self
				document:	'{"asset":{"version":"2.0"},"scenes":[{"nodes":[0,2]}],
"nodes":[{"name":"hip","children":[1]},{"name":"knee"},{"name":"tail","translation":[0,0,1]}],
"skins":[{"joints":[0,1]},{"joints":[2]}]}'
				floats:	#(  )
		).

	self
		assert:
		(
			reader bones
				collect:	#name
		) asArray
		equals:	#( 'hip' 'knee' 'tail' ).

	self
		assert:
		(
			reader bones
				collect:	#parent
		) asArray
		equals:	#( -1 0 -1 ).

	skin := reader skins second.

	self
		assert:
		(
			skin
				numberedJoints:	#[0 0 0 0]
		)
		equals:	#[2 0 2 0].
]

{ #category : 'tests' }
GltfSceneRudesheimTest >> testPhysicalMaterialIsRead [
	|
		reader
		material
	|

	reader := Rudesheim Scene Gltf Reader new.

	material :=
		Rudesheim Scene Material
			fromGltfReader:	reader
			definition:
			{
				( 'alphaMode' -> 'MASK' ).
				( 'emissiveFactor' -> #( 1 0 0 ) ).
				'pbrMetallicRoughness' ->
				{
					( 'metallicFactor' -> 0.25 ).
					( 'roughnessFactor' -> 0.5 )
				} asDictionary
			} asDictionary
			indexCount:	3.

	self
		assert:	material metallic
		equals:	0.25.

	self
		assert:	material roughness
		equals:	0.5.

	self
		assert:	material emissive
		equals:	#( 1 0 0 ).

	self
		assert:	material emissiveStrength
		equals:	1.

	self
		assert:	material isMasked.

	self
		deny:	material isBlended.

	self
		assert:	material ormTextures isEmpty.
]

{ #category : 'tests' }
GltfSceneRudesheimTest >> testAMeshOfTheSecondSkinMovesWithItsBones [
	"a triangle on the only joint of the second skin: the six zero floats are its joint numbers. Slots without weight are renumbered too"
	|
		reader
		file
		part
	|

	file :=
	(
		self
			document:	'{"asset":{"version":"2.0"},"scenes":[{"nodes":[0,1,2,3]}],
"nodes":[{"name":"hip"},{"name":"knee"},{"name":"tail"},{"mesh":0,"skin":1}],
"skins":[{"joints":[0,1]},{"joints":[2]}],
"meshes":[{"primitives":[{"attributes":{"POSITION":0,"NORMAL":1,"TEXCOORD_0":2,"JOINTS_0":3,"WEIGHTS_0":4}}]}],
"buffers":[{"uri":"data.bin","byteLength":168}],
"bufferViews":[{"buffer":0,"byteOffset":0,"byteLength":36},{"buffer":0,"byteOffset":36,"byteLength":36},{"buffer":0,"byteOffset":72,"byteLength":24},{"buffer":0,"byteOffset":96,"byteLength":24},{"buffer":0,"byteOffset":120,"byteLength":48}],
"accessors":[{"bufferView":0,"componentType":5126,"count":3,"type":"VEC3"},{"bufferView":1,"componentType":5126,"count":3,"type":"VEC3"},{"bufferView":2,"componentType":5126,"count":3,"type":"VEC2"},{"bufferView":3,"componentType":5123,"count":3,"type":"VEC4"},{"bufferView":4,"componentType":5126,"count":3,"type":"VEC4"}]}'
			floats:	#( 0 0 0 1 0 0 0 1 0 ) , #( 0 0 1 0 0 1 0 0 1 ) , #( 0 0 1 0 0 1 ) , #( 0 0 0 0 0 0 ) , #( 1 0 0 0 1 0 0 0 1 0 0 0 )
	) file.

	reader := Rudesheim Scene Gltf Reader new.

	reader
		open:	file.

	part := reader parts first.

	self
		assert:	part jointIndices
		equals:
		(
			Rudesheim Scene Bytes
				bytesOfShorts:	#( 2 2 2 2 2 2 2 2 2 2 2 2 )
		).
]

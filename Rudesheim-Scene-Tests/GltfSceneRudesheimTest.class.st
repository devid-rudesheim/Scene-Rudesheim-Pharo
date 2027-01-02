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
	|

	folder := FileLocator temp asFileReference / ( 'rudesheim-scene-gltf-test-' , UUID new asString36 ).
	folder ensureCreateDirectory.

	"two times and two translations"
	bytes := ByteArray new: 32.
	#( 0.0 1.0 0.0 0.0 0.0 1.0 0.0 0.0 )
		doWithIndex: [ :each :index | bytes float32AtOffset: ( index - 1 ) * 4 put: each. ].
	folder / 'move.bin' binaryWriteStreamDo: [ :stream | stream nextPutAll: bytes. ].

	folder / 'move.gltf'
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
			( Rudesheim Scene Reader for: folder / 'move.gltf' )
				readMotion: folder / 'move.gltf'
				entry: Rudesheim Scene ManifestMotionEntry new.
			'no error'.
		]
			on: Error
			do: [ :error | error messageText. ].
	]
		ensure: [ folder ensureDeleteAll. ].
]

{ #category : 'tests' }
GltfSceneRudesheimTest >> testCubicSplineMotionIsRejected [
	self
		assert:
		(
			self
				motionErrorWithInterpolation:	'CUBICSPLINE'
		)
		equals:	'unsupported interpolation: CUBICSPLINE'.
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

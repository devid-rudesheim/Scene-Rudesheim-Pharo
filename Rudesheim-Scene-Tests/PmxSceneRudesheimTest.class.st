"
A hand made PMX with every way of weighting a vertex, and pictures of both formats.
"
Class {
	#name : 'PmxSceneRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Scene-Tests-Tests',
	#package : 'Rudesheim-Scene-Tests',
	#tag : 'Tests'
}

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> floats: anArray
on: aWriteStream [
	anArray
		do:
		[ :each |
			|
				bytes
			|

			bytes :=
				ByteArray
					new:	4.

			bytes
				float32AtOffset:	0
				put:	each asFloat.

			aWriteStream
				nextPutAll:	bytes.
		].
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> integer: anInteger
size: aSizeInteger
on: aWriteStream [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	aSizeInteger.

	bytes
		integerAt:	1
		put:	anInteger
		size:	aSizeInteger
		signed:	anInteger negative.

	aWriteStream
		nextPutAll:	bytes.
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> text: aString
on: aWriteStream [
	|
		bytes
	|

	bytes := aString utf8Encoded.

	self
		integer:	bytes size
		size:	4
		on:	aWriteStream.

	aWriteStream
		nextPutAll:	bytes.
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> vertexAt: anArray
weighting: aByteArray
on: aWriteStream [
	"position, a normal facing the viewer of PMX, texture coordinates, one additional vector, the weighting and the edge scale"
	self
		floats:	anArray , #( 0 0 -1 0.5 0.25 9 9 9 9 )
		on:	aWriteStream.

	aWriteStream
		nextPutAll:	aByteArray.

	self
		floats:	#( 2 )
		on:	aWriteStream.
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> weighting: aTypeInteger
bones: aBoneArray
floats: aFloatArray [
	|
		stream
	|

	stream := ByteArray new writeStream.

	stream
		nextPut:	aTypeInteger.

	stream
		nextPutAll:	aBoneArray asByteArray.

	self
		floats:	aFloatArray
		on:	stream.

	^ stream contents.
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> writeVerticesOn: aWriteStream [
	self
		integer:	5
		size:	4
		on:	aWriteStream.

	"position, kind of weighting, bones, floats"
	#(
		#( #(0 0 0) 0 #(1) #() )
		#( #(0 1 0) 1 #(1 2) #(0.25) )
		#( #(1 0 0) 2 #(0 1 2 255) #(0.5 0.25 0.25 0) )
		#( #(1 1 0) 3 #(0 1) #(0.75 1 2 3 4 5 6 7 8 9) )
		#( #(2 2 0) 4 #(2 1 0 0) #(1 0 0 0) )
	)
		do:
		[ :each |
			self
				vertexAt:	each first
				weighting:
				(
					self
						weighting:	each second
						bones:	each third
						floats:	each fourth
				)
				on:	aWriteStream.
		].

	self
		integer:	3
		size:	4
		on:	aWriteStream.

	aWriteStream
		nextPutAll:	#[0 1 2].
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> writeMaterialOn: aWriteStream [
	self
		integer:	2
		size:	4
		on:	aWriteStream.

	self
		text:	'a.bmp'
		on:	aWriteStream;
		text:	'tex\b.tga'
		on:	aWriteStream.

	self
		integer:	1
		size:	4
		on:	aWriteStream.

	self
		text:	'skin'
		on:	aWriteStream;
		text:	''
		on:	aWriteStream.

	self
		floats:	#( 1 1 1 1 0 0 0 5 0.5 0.5 0.5 )
		on:	aWriteStream.

	aWriteStream
		nextPut:	17.

	self
		floats:	#( 0 0 0 1 2 )
		on:	aWriteStream.

	"texture, no sphere, sphere mode, the model's own toon picture"
	aWriteStream
		nextPutAll:	#[0 255 0 0 1].

	self
		text:	''
		on:	aWriteStream.

	self
		integer:	3
		size:	4
		on:	aWriteStream.
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> writeBonesOn: aWriteStream [
	self
		integer:	3
		size:	4
		on:	aWriteStream.

	self
		text:	'root'
		on:	aWriteStream;
		text:	''
		on:	aWriteStream.

	self
		floats:	#( 0 1 2 )
		on:	aWriteStream.

	aWriteStream
		nextPut:	255.

	#( #(0 4) #(0 2) )
		do:
		[ :each |
			self
				integer:	each first
				size:	each last
				on:	aWriteStream.
		].

	self
		floats:	#( 0 0 0 )
		on:	aWriteStream.

	"a tail that is a bone, and inverse kinematics"
	self
		text:	'ik'
		on:	aWriteStream;
		text:	''
		on:	aWriteStream.

	self
		floats:	#( 1 0 0 )
		on:	aWriteStream.

	aWriteStream
		nextPut:	0.

	#( #(1 4) #(16r21 2) )
		do:
		[ :each |
			self
				integer:	each first
				size:	each last
				on:	aWriteStream.
		].

	aWriteStream
		nextPutAll:	#[0 2].

	self
		integer:	4
		size:	4
		on:	aWriteStream.

	self
		floats:	#( 0.5 )
		on:	aWriteStream.

	self
		integer:	1
		size:	4
		on:	aWriteStream.

	aWriteStream
		nextPutAll:	#[1 1].

	self
		floats:	#( -1 0 0 0 0 0 )
		on:	aWriteStream.

	"rotation and translation appended from the root"
	self
		text:	'follow'
		on:	aWriteStream;
		text:	''
		on:	aWriteStream.

	self
		floats:	#( 0 0 1 )
		on:	aWriteStream.

	aWriteStream
		nextPut:	0.

	self
		integer:	0
		size:	4
		on:	aWriteStream.

	self
		integer:	16r300
		size:	2
		on:	aWriteStream.

	self
		floats:	#( 0 0 0 )
		on:	aWriteStream.

	aWriteStream
		nextPut:	0.

	self
		floats:	#( 0.5 )
		on:	aWriteStream.
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> writeMorph: aString
kind: aKindInteger
on: aWriteStream [
	"one element follows"
	self
		text:	aString
		on:	aWriteStream;
		text:	''
		on:	aWriteStream.

	aWriteStream
		nextPut:	1;
		nextPut:	aKindInteger.

	self
		integer:	1
		size:	4
		on:	aWriteStream.
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> writeMorphsOn: aWriteStream [
	self
		integer:	5
		size:	4
		on:	aWriteStream.

	self
		writeMorph:	'move'
		kind:	1
		on:	aWriteStream.

	aWriteStream
		nextPut:	0.

	self
		floats:	#( 0 -1 2 )
		on:	aWriteStream.

	self
		writeMorph:	'group'
		kind:	0
		on:	aWriteStream.

	aWriteStream
		nextPut:	0.

	self
		floats:	#( 0.5 )
		on:	aWriteStream.

	"multiplies the colours of every material"
	self
		writeMorph:	'tint'
		kind:	8
		on:	aWriteStream.

	aWriteStream
		nextPutAll:	#[255 0].

	self
		floats:
		#( 0.5 1 1 1 1 1 1 1 1 0.5 1 ) ,
		(
			Array
				new:	17
				withAll:	1
		)
		on:	aWriteStream.

	self
		writeMorph:	'bend'
		kind:	2
		on:	aWriteStream.

	aWriteStream
		nextPut:	0.

	self
		floats:	#( 0 0 0 0 0 0 1 )
		on:	aWriteStream.

	self
		writeMorph:	'slide'
		kind:	3
		on:	aWriteStream.

	aWriteStream
		nextPut:	0.

	self
		floats:	#( 0 0 0 0 )
		on:	aWriteStream.
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> writePhysicsOn: aWriteStream [
	"a display frame naming a bone and a morph, a rigid body and a joint"
	self
		integer:	1
		size:	4
		on:	aWriteStream.

	self
		text:	'frame'
		on:	aWriteStream;
		text:	''
		on:	aWriteStream.

	aWriteStream
		nextPut:	0.

	self
		integer:	2
		size:	4
		on:	aWriteStream.

	aWriteStream
		nextPutAll:	#[0 1 1 1].

	self
		integer:	1
		size:	4
		on:	aWriteStream.

	self
		text:	'body'
		on:	aWriteStream;
		text:	''
		on:	aWriteStream.

	aWriteStream
		nextPutAll:	#[1 2 255 255 1].

	self
		floats:	#( 1 2 3 4 5 6 0 0 0 1 0.5 0.5 0.25 0.75 )
		on:	aWriteStream.

	aWriteStream
		nextPut:	2.

	self
		integer:	1
		size:	4
		on:	aWriteStream.

	self
		text:	'joint'
		on:	aWriteStream;
		text:	''
		on:	aWriteStream.

	aWriteStream
		nextPutAll:	#[0 0 0].

	self
		floats:
		#( 1 2 3 0 0 0 ) ,
		(
			Array
				new:	18
				withAll:	0.5
		)
		on:	aWriteStream.
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> bytes [
	|
		stream
	|

	stream := ByteArray new writeStream.

	stream
		nextPutAll:	'PMX ' asByteArray.

	self
		floats:	#( 2.1 )
		on:	stream.

	stream
		nextPutAll:	#[8 1 1 1 1 1 1 1 1].

	4
		timesRepeat:
		[
			self
				text:	''
				on:	stream.
		].

	self
		writeVerticesOn:	stream.

	self
		writeMaterialOn:	stream.

	self
		writeBonesOn:	stream.

	self
		writeMorphsOn:	stream.

	self
		writePhysicsOn:	stream.

	^ stream contents.
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> bitmap [
	"2 x 2, 24 bit, the bottom row first: red green below blue white"
	|
		stream
	|

	stream := ByteArray new writeStream.

	stream
		nextPutAll:	'BM' asByteArray.

	#( #(70 4) #(0 4) #(54 4) #(40 4) #(2 4) #(2 4) #(1 2) #(24 2) )
		do:
		[ :each |
			self
				integer:	each first
				size:	each last
				on:	stream.
		].

	stream
		nextPutAll:
		(
			ByteArray
				new:	24
		).

	#( #[0 0 255 0 255 0 0 0] #[255 0 0 255 255 255 0 0] )
		do:
		[ :each |
			stream
				nextPutAll:	each.
		].

	^ stream contents.
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> targa [
	"2 x 2, 32 bit, run length encoded, the top row first"
	^ #[0 0 10 0 0 0 0 0 0 0 0 0 2 0 2 0 32 40 131 10 20 30 40].
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> write: aByteArray [
	"the model file in a folder of its own, with its pictures"
	|
		folder
		model
	|

	folder := FileLocator temp asFileReference / 'rudesheim-scene-pmx-test'.
	folder ensureDeleteAll.
	( folder / 'tex' ) ensureCreateDirectory.

	folder / 'a.bmp'
		binaryWriteStreamDo:
		[ :stream |
			stream
				nextPutAll:	self bitmap.
		].

	folder / 'tex' / 'b.tga'
		binaryWriteStreamDo:
		[ :stream |
			stream
				nextPutAll:	self targa.
		].

	model := folder / 'model.pmx'.

	model
		binaryWriteStreamDo:
		[ :stream |
			stream
				nextPutAll:	aByteArray.
		].

	^ model.
]

{ #category : 'fixtures' }
PmxSceneRudesheimTest >> sourceModel [
	|
		sceneNamespace
		entry
		file
	|

	sceneNamespace := Rudesheim Scene.

	file :=
		self
			write:	self bytes.

	entry := sceneNamespace ManifestEntry new.

	entry
		appliedMorphNames:	#( 'tint' ).

	^
	(
		sceneNamespace Reader
			for:	file
	)
		read:	file
		entry:	entry.
]

{ #category : 'tests' }
PmxSceneRudesheimTest >> testReadsEveryWayOfWeighting [
	|
		part
		spherical
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.
	part := self sourceModel parts first.
	spherical := part sphericalDeform.

	self
		assert:
		(
			bytesClass
				floatsOf:	part jointWeights
		) asArray
		equals:	#( 1.0 0.0 0.0 0.0 0.25 0.75 0.0 0.0 0.5 0.25 0.25 0.0 0.75 0.25 0.0 0.0 1.0 0.0 0.0 0.0 ).

	self
		assert:
		(
			bytesClass
				unsignedShortsOf:	part jointIndices
		) asArray
		equals:	#( 1 0 0 0 1 2 0 0 0 1 2 0 0 1 0 0 2 1 0 0 ).

	self
		assert:
		(
			bytesClass
				unsignedLongsOf:	spherical vertexIndices
		) asArray
		equals:	#( 3 ).

	self
		assert:
		(
			bytesClass
				floatsOf:	spherical parameters
		) asArray
		equals:	#( 1.0 2.0 3.0 4.0 5.0 6.0 7.0 8.0 9.0 ).
]

{ #category : 'tests' }
PmxSceneRudesheimTest >> testKeepsTheCoordinatesOfTheFile [
	|
		part
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.
	part := self sourceModel parts first.

	self
		assert:
		(
			bytesClass
				floats:	part positions
				at:	1
				size:	3
		) asArray
		equals:	#( 0.0 1.0 0.0 ).

	self
		assert:
		(
			bytesClass
				floats:	part normals
				at:	0
				size:	3
		) asArray
		equals:	#( 0.0 0.0 -1.0 ).

	self
		assert:
		(
			bytesClass
				floats:	part textureCoordinates
				at:	0
				size:	2
		) asArray
		equals:	#( 0.5 0.25 ).

	self
		assert:
		(
			bytesClass
				floatsOf:	part edgeScales
		) first
		equals:	2.0.
]

{ #category : 'tests' }
PmxSceneRudesheimTest >> testReadsMaterialAndPictures [
	|
		material
		bitmap
	|

	material := self sourceModel parts first materials first.
	bitmap := material baseTextures first.

	self
		assert:	material diffuse asArray
		equals:	#( 0.5 1.0 1.0 1.0 ).

	self
		assert:	material ambient asArray
		equals:	#( 0.5 0.25 0.5 ).

	self
		assert:	material sphereTextures size
		equals:	0.

	self
		assert:	material isEdged.

	self
		assert:	material isDoubleSided.

	self
		assert:	material indexCount
		equals:	3.

	self
		assert:	bitmap extent
		equals:	2 @ 2.

	self
		assert:	bitmap pixels
		equals:	#[0 0 255 255 255 255 255 255 255 0 0 255 0 255 0 255].

	self
		assert:	bitmap isClamped.

	self
		assert:	material toonTextures first pixels
		equals:	#[30 20 10 40 30 20 10 40 30 20 10 40 30 20 10 40].
]

{ #category : 'tests' }
PmxSceneRudesheimTest >> testKeepsOnlyMorphsThatMoveVertices [
	|
		morphs
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.
	morphs := self sourceModel parts first morphs.

	self
		assert:
		(
			morphs
				collect:	#name
		) asArray
		equals:	#( 'move' 'group' ).

	self
		assert:
		(
			bytesClass
				floatsOf:	morphs first deltas
		) asArray
		equals:	#( 0.0 -1.0 2.0 ).

	self
		assert:
		(
			bytesClass
				floatsOf:	morphs second deltas
		) asArray
		equals:	#( 0.0 -0.5 1.0 ).
]

{ #category : 'tests' }
PmxSceneRudesheimTest >> testReadsBonesBodiesAndJoints [
	|
		model
		bones
		bodies
	|

	model := self sourceModel.
	bones := model bones.
	bodies := model bodies.

	self
		assert:
		(
			bones
				collect:	#name
		) asArray
		equals:	#( 'root' 'ik' 'follow' ).

	self
		assert:	bones second parent
		equals:	0.

	self
		assert:	bodies names first
		equals:	'body'.

	self
		assert:
		(
			Rudesheim Scene Bytes
				floats:	bodies sizes
				at:	0
				size:	3
		) asArray
		equals:	#( 1.0 2.0 3.0 ).

	self
		assert:	model joints names first
		equals:	'joint'.
]

{ #category : 'tests' }
PmxSceneRudesheimTest >> testReadsTheRig [
	|
		rig
		bones
		solver
		link
		follower
	|

	rig :=
		Rudesheim Scene PMX Reader new
			readRig:
			(
				self
					write:	self bytes
			).

	bones := rig bones.
	solver := bones second inverseKinematics first.
	link := solver links first.
	follower := bones third.

	self
		assert:	rig morphNames asArray
		equals:	#( 'move' 'group' ).

	self
		assert:	solver target
		equals:	2.

	self
		assert:	solver loopCount
		equals:	4.

	self
		assert:	link bone
		equals:	1.

	self
		assert:	link lower asArray
		equals:	#( -1.0 0.0 0.0 ).

	self
		assert:	follower appendSource
		equals:	0.

	self
		assert:	follower appendRatio
		equals:	0.5.
]

{ #category : 'tests' }
PmxSceneRudesheimTest >> testKeepsWhatTheApplicationAttaches [
	|
		sceneNamespace
		folder
		manifest
		database
	|

	sceneNamespace := Rudesheim Scene.

	folder :=
	(
		self
			write:	self bytes
	) parent.

	manifest := folder / 'manifest.ston'.
	database := folder / 'assets.soil'.

	manifest
		writeStreamDo:
		[ :stream |
			stream
				nextPutAll:	'[ ManifestEntrySceneRudesheim { #name : ''shape'', #path : ''model.pmx'', #license : ''test'' } ]'.
		].

	(
		sceneNamespace Builder
			onManifest:	manifest
			attachments:	self
	)
		buildInto:	database.

	(
		sceneNamespace Store
			onPath:	database
	)
		readDo:
		[ :catalog |
			self
				assert:	catalog attachmentNames
				equals:	#( 'skin' ).

			self
				assert:
				(
					catalog
						attachmentNamed:	'skin'
				) indexCount
				equals:
				(
					catalog
						graphicsModelNamed:	'shape'
				) materials first indexCount.
		].
]

{ #category : 'private' }
PmxSceneRudesheimTest >> attachmentsFor: aGraphicsModel [
	"stands in for an application: anything with a name can be kept, here a copy of the first material"
	^
	{
		aGraphicsModel materials first copy
	}.
]

{ #category : 'tests' }
PmxSceneRudesheimTest >> testBuildsADatabase [
	|
		sceneNamespace
		folder
		manifest
		database
	|

	sceneNamespace := Rudesheim Scene.

	folder :=
	(
		self
			write:	self bytes
	) parent.

	manifest := folder / 'manifest.ston'.
	database := folder / 'assets.soil'.

	manifest
		writeStreamDo:
		[ :stream |
			stream
				nextPutAll:	'[ ManifestEntrySceneRudesheim { #name : ''shape'', #path : ''model.pmx'', #license : ''test'' } ]'.
		].

	(
		sceneNamespace Builder
			onManifest:	manifest
	)
		buildInto:	database.

	(
		sceneNamespace Store
			onPath:	database
	)
		readDo:
		[ :catalog |
			self
				assert:
				(
					catalog
						graphicsModelNamed:	'shape'
				) materials first name
				equals:	'skin'.
		].
]

{ #category : 'tests' }
PmxSceneRudesheimTest >> testRejectsAnotherFile [
	|
		file
	|

	file :=
		self
			write:	#[1 2 3 4 5 6 7 8].

	self
		should:
		[
			Rudesheim Scene PMX Reader new
				readRig:	file.
		]
		raise:	Error.
]

{ #category : 'tests' }
PmxSceneRudesheimTest >> testRejectsBytesLeftOver [
	|
		sceneNamespace
		entry
		file
	|

	sceneNamespace := Rudesheim Scene.

	file :=
		self
			write:	self bytes , #[0].

	entry := sceneNamespace ManifestEntry new.

	self
		should:
		[
			sceneNamespace PMX Reader new
				read:	file
				entry:	entry.
		]
		raise:	Error.
]

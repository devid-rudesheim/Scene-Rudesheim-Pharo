Class {
	#name : 'FbxSceneRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Scene-Tests',
	#package : 'Rudesheim-Scene-Tests'
}

{ #category : 'accessing' }
FbxSceneRudesheimTest >> lShape [
	"a concave hexagon of area 3 in the xy plane"
	^ #( 0 0 0 2 0 0 2 1 0 1 1 0 1 2 0 0 2 0 ).
]

{ #category : 'private' }
FbxSceneRudesheimTest >> record: aString
values: anArray
children: aCollection [
	^
	{
		aString.
		anArray.
		aCollection
	}.
]

{ #category : 'private' }
FbxSceneRudesheimTest >> record: aString
values: anArray [
	^ self
		record:	aString
		values:	anArray
		children:	#(  ).
]

{ #category : 'private' }
FbxSceneRudesheimTest >> write: anArray
on: aWriteStream [
	|
		start
		name
		end
	|

	start := aWriteStream position.
	name := anArray first asByteArray.

	aWriteStream
		nextPutAll:
		(
			ByteArray
				new:	12
		).

	aWriteStream
		nextPut:	name size.

	aWriteStream
		nextPutAll:	name.

	anArray second
		do:
		[ :each |
			self
				writeValue:	each
				on:	aWriteStream.
		].

	anArray third isEmpty
		ifFalse:
		[
			anArray third
				do:
				[ :each |
					self
						write:	each
						on:	aWriteStream.
				].

			aWriteStream
				nextPutAll:
				(
					ByteArray
						new:	13
				).
		].

	end := aWriteStream position.

	aWriteStream
		position:	start.

	aWriteStream
		nextPutAll:
		(
			self
				uint32:	end
		).

	aWriteStream
		nextPutAll:
		(
			self
				uint32:	anArray second size
		).

	aWriteStream
		position:	end.
]

{ #category : 'private' }
FbxSceneRudesheimTest >> writeValue: anObject
on: aWriteStream [
	anObject isString
		ifTrue:
		[
			aWriteStream
				nextPut:	$S asInteger.

			aWriteStream
				nextPutAll:
				(
					self
						uint32:	anObject utf8Encoded size
				).

			aWriteStream
				nextPutAll:	anObject utf8Encoded.

			^ self.
		].

	anObject isArray
		ifTrue:
		[
			^ self
				writeArray:	anObject
				on:	aWriteStream.
		].

	anObject isInteger
		ifTrue:
		[
			aWriteStream
				nextPut:	$L asInteger.

			aWriteStream
				nextPutAll:
				(
					(
						ByteArray
							new:	8
					)
						signedLongLongAt:	1
						put:	anObject;
						yourself
				).

			^ self.
		].

	aWriteStream
		nextPut:	$D asInteger.

	aWriteStream
		nextPutAll:
		(
			(
				ByteArray
					new:	8
			)
				doubleAt:	1
				put:	anObject asFloat;
				yourself
		).
]

{ #category : 'private' }
FbxSceneRudesheimTest >> writeArray: anArray
on: aWriteStream [
	"whole numbers as int32, others as double"
	|
		isWhole
		bytes
		size
	|

	isWhole :=
		anArray
			allSatisfy:	#isInteger.

	size := 8.

	isWhole
		ifTrue:
		[
			size := 4.
		].

	bytes :=
		ByteArray
			new:	anArray size * size.

	anArray
		doWithIndex:
		[ :each :index |
			isWhole
				ifTrue:
				[
					bytes
						signedLongAt:	( index - 1 ) * size + 1
						put:	each.
				]
				ifFalse:
				[
					bytes
						doubleAt:	( index - 1 ) * size + 1
						put:	each asFloat.
				].
		].

	aWriteStream
		nextPut:
		(
			isWhole
				ifTrue:
				[
					$i.
				]
				ifFalse:
				[
					$d.
				]
		) asInteger.

	aWriteStream
		nextPutAll:
		(
			self
				uint32:	anArray size
		).

	aWriteStream
		nextPutAll:
		(
			self
				uint32:	0
		).

	aWriteStream
		nextPutAll:
		(
			self
				uint32:	bytes size
		).

	aWriteStream
		nextPutAll:	bytes.
]

{ #category : 'private' }
FbxSceneRudesheimTest >> uint32: anInteger [
	^
	(
		ByteArray
			new:	4
	)
		unsignedLongAt:	1
		put:	anInteger;
		yourself.
]

{ #category : 'private' }
FbxSceneRudesheimTest >> layer: aString
values: aValuesString
of: anArray
index: anIndexArray [
	^ self
		record:	aString
		values:	#(  )
		children:
		{
			self
				record:	'MappingInformationType'
				values:	#( 'ByPolygonVertex' ).
			self
				record:	'ReferenceInformationType'
				values:	#( 'IndexToDirect' ).
			self
				record:	aValuesString
				values:
				{
					anArray
				}.
			self
				record:	aValuesString , 'Index'
				values:
				{
					anIndexArray
				}
		}.
]

{ #category : 'private' }
FbxSceneRudesheimTest >> geometry [
	|
		normals
		coordinates
		normalLayer
		uvLayer
		zeros
	|

	zeros := #( 0 0 0 0 0 0 ).
	normals := #( 0.0 0.0 1.0 ).
	coordinates := #( 0.25 0.25 ).

	normalLayer :=
		self
			record:	'LayerElementNormal'
			values:	#(  )
			children:
			{
				self
					record:	'MappingInformationType'
					values:	#( 'ByPolygonVertex' ).
				self
					record:	'ReferenceInformationType'
					values:	#( 'IndexToDirect' ).
				self
					record:	'Normals'
					values:
					{
						normals
					}.
				self
					record:	'NormalsIndex'
					values:
					{
						zeros
					}
			}.

	uvLayer :=
		self
			record:	'LayerElementUV'
			values:	#(  )
			children:
			{
				self
					record:	'MappingInformationType'
					values:	#( 'ByPolygonVertex' ).
				self
					record:	'ReferenceInformationType'
					values:	#( 'IndexToDirect' ).
				self
					record:	'UV'
					values:
					{
						coordinates
					}.
				self
					record:	'UVIndex'
					values:
					{
						zeros
					}
			}.

	^ self
		record:	'Geometry'
		values:	#( 10 'shape' 'Mesh' )
		children:
		{
			self
				record:	'Vertices'
				values:
				{
					self lShape
						collect:	#asFloat
				}.
			self
				record:	'PolygonVertexIndex'
				values:	#( #(0 1 2 3 4 -6) ).
			normalLayer.
			uvLayer.
			self
				record:	'LayerElementMaterial'
				values:	#(  )
				children:
				{
					self
						record:	'Materials'
						values:	#( #(0) ).
					self
						record:	'MappingInformationType'
						values:	#( 'AllSame' )
				}
		}.
]

{ #category : 'private' }
FbxSceneRudesheimTest >> model: anIdInteger
named: aString [
	|
		rotation
	|

	rotation :=
		self
			record:	'P'
			values:	#( 'Lcl Rotation' 'Lcl Rotation' '' 'A' -90.0 0.0 0.0 ).

	^ self
		record:	'Model'
		values:
		{
			anIdInteger.
			aString.
			'Mesh'
		}
		children:
		{
			self
				record:	'Properties70'
				values:	#(  )
				children:
				{
					rotation
				}
		}.
]

{ #category : 'private' }
FbxSceneRudesheimTest >> bytes [
	|
		material
		objects
		connections
	|

	material :=
		self
			record:	'Material'
			values:	#( 30 'paint' '' )
			children:
			{
				self
					record:	'Properties70'
					values:	#(  )
					children:
					{
						self
							record:	'P'
							values:	#( 'DiffuseColor' 'Color' '' 'A' 0.0 0.0 0.0 ).
						self
							record:	'P'
							values:	#( 'Opacity' 'double' 'Number' '' 0.5 )
					}
			}.

	objects :=
		self
			record:	'Objects'
			values:	#(  )
			children:
			{
				self geometry.
				self box.
				self
					model:	20
					named:	'SM_Shape'.
				self
					model:	21
					named:	'UBX_SM_Shape_00'.
				material
			}.

	connections :=
		#( #(10 20) #(30 20) #(11 21) )
			collect:
			[ :each |
				self
					record:	'C'
					values:
					{
						'OO'.
						each first.
						each second
					}.
			].

	^ self
		fileOf:	objects
		connections:	connections.
]

{ #category : 'private' }
FbxSceneRudesheimTest >> box [
	"a collision box from (0 0 0) to (2 4 6) before it is turned"
	^ self
		record:	'Geometry'
		values:	#( 11 'box' 'Mesh' )
		children:
		{
			self
				record:	'Vertices'
				values:
				{
					#( 0.0 0.0 0.0 2.0 0.0 0.0 0.0 4.0 0.0 2.0 4.0 6.0 )
				}
		}.
]

{ #category : 'private' }
FbxSceneRudesheimTest >> fileOf: aRecordArray
connections: anArray [
	^ ByteArray
		streamContents:
		[ :stream |
			|
				body
			|

			body :=
				WriteStream
					on:	ByteArray new.

			body
				nextPutAll:	'Kaydara FBX Binary  ' asByteArray.

			body
				nextPutAll:	#[0 26 0].

			body
				nextPutAll:
				(
					self
						uint32:	7400
				).

			self
				write:	aRecordArray
				on:	body.

			self
				write:
				(
					self
						record:	'Connections'
						values:	#(  )
						children:	anArray
				)
				on:	body.

			body
				nextPutAll:
				(
					ByteArray
						new:	13
				).

			stream
				nextPutAll:	body contents.
		].
]

{ #category : 'private' }
FbxSceneRudesheimTest >> sourceModel [
	|
		file
	|

	file := FileLocator temp asFileReference / 'rudesheim-scene-test.fbx'.
	file ensureDelete.

	file
		binaryWriteStreamDo:
		[ :stream |
			stream
				nextPutAll:	self bytes.
		].

	^
	(
		Rudesheim Scene Reader
			for:	file
	)
		read:	file
		entry:	Rudesheim Scene ManifestEntry new.
]

{ #category : 'tests' }
FbxSceneRudesheimTest >> testReadsAStaticModel [
	"the collision box is not drawn, the concave face becomes four triangles and the model turns to Y up"
	|
		sourceModel
		part
		bytesClass
		material
	|

	bytesClass := Rudesheim Scene Bytes.
	sourceModel := self sourceModel.

	self
		assert:	sourceModel parts size
		equals:	1.

	part := sourceModel parts first.

	self
		assert:	part vertexCount
		equals:	6.

	self
		assert:	part indices size
		equals:	12 * 4.

	material := part materials first.

	self
		assert:	material name
		equals:	'paint'.

	self
		assert:	material indexCount
		equals:	12.

	self
		assert:	material diffuse asArray
		equals:	#( 0.0 0.0 0.0 0.5 ).

	self
		assert:
		(
			part placement
				transformPoint:	#( 0 2 0 )
		) third
		closeTo:	-2.

	self
		assert:
		(
			bytesClass
				floatsOf:	part textureCoordinates
		) second
		closeTo:	0.75.
]

{ #category : 'tests' }
FbxSceneRudesheimTest >> testConcavePolygonKeepsItsArea [
	|
		corners
		triangles
		area
		polygonClass
	|

	polygonClass := Rudesheim Scene Polygon.

	corners :=
	(
		1
			to:	6
	)
		collect:
		[ :each |
			self lShape
				copyFrom:	each * 3 - 2
				to:	each * 3.
		].

	triangles :=
	(
		polygonClass
			onPoints:	corners
	) triangles.

	area :=
	(
		1
			to:	triangles size
			by:	3
	)
		inject:	0
		into:
		[ :sum :each |
			|
				a
				b
				c
			|

			a :=
				corners
					at:
					(
						triangles
							at:	each
					).

			b :=
				corners
					at:
					(
						triangles
							at:	each + 1
					).

			c :=
				corners
					at:
					(
						triangles
							at:	each + 2
					).

			sum +
			(
				( ( b first - a first ) ) * ( c second - a second ) -
				(
					( ( b second - a second ) ) * ( c first - a first )
				) / 2
			).
		].

	self
		assert:	triangles size
		equals:	12.

	self
		assert:	area
		closeTo:	3.
]

{ #category : 'tests' }
FbxSceneRudesheimTest >> testPolygonWithoutWidthHasNoTriangle [
	self
		assert:
		(
			Rudesheim Scene Polygon
				onPoints:	#( #(0 0 0) #(1 0 0) #(2 0 0) )
		) triangles isEmpty.
]

{ #category : 'private' }
FbxSceneRudesheimTest >> picturedBytes [
	"the shape with pictures, emission and a collision box"
	|
		textures
		links
		objects
		material
		box
	|

	material :=
		self
			record:	'Material'
			values:	#( 30 'paint' '' )
			children:
			{
				self
					record:	'Properties70'
					values:	#(  )
					children:
					{
						self
							record:	'P'
							values:	#( 'EmissiveColor' 'Color' '' 'A' 1.0 1.0 1.0 ).
						self
							record:	'P'
							values:	#( 'EmissiveFactor' 'Number' '' 'A' 3.0 )
					}
			}.

	box := self box.

	textures :=
		#( #(40 'T_a_BaseColor.png') #(41 'T_a_NormalGL.png') #(42 'T_a_Emissive.png') )
			collect:
			[ :each |
				self
					record:	'Texture'
					values:
					{
						each first.
						'picture'.
						''
					}
					children:
					{
						self
							record:	'RelativeFilename'
							values:
							{
								( 'D:\\pack\\' , each second )
							}
					}.
			].

	links :=
		#( #(40 'DiffuseColor') #(41 'NormalMap') #(42 'EmissiveColor') #(40 'TransparencyFactor') )
			collect:
			[ :each |
				self
					record:	'C'
					values:
					{
						'OP'.
						each first.
						30.
						each second
					}.
			].

	objects :=
		self
			record:	'Objects'
			values:	#(  )
			children:
			{
				self geometry.
				box.
				self
					model:	20
					named:	'SM_Shape'.
				self
					model:	21
					named:	'UBX_SM_Shape_00'.
				material
			} , textures.

	^ self
		fileOf:	objects
		connections:
		(
			#( #(10 20) #(30 20) #(11 21) )
				collect:
				[ :each |
					self
						record:	'C'
						values:
						{
							'OO'.
							each first.
							each second
						}.
				]
		) , links.
]

{ #category : 'private' }
FbxSceneRudesheimTest >> buildPictured [
	"the database built from picturedBytes and pictures of one colour each"
	|
		folder
		form
	|

	folder := FileLocator temp asFileReference / 'rudesheim-scene-fbx-test'.
	folder ensureDeleteAll.
	( folder / 'Textures' ) ensureCreateDirectory.

	form :=
		Form
			extent:	2 @ 2
			depth:	32.

	form
		fillColor:	Color red.

	#( 'T_a_BaseColor.png' 'T_a_NormalGL.png' 'T_a_Emissive.png' 'T_a_ORM.png' )
		do:
		[ :each |
			PNGReadWriter
				putForm:	form
				onFileNamed:	( folder / 'Textures' / each ) fullName.
		].

	folder / 'shape.fbx'
		binaryWriteStreamDo:
		[ :stream |
			stream
				nextPutAll:	self picturedBytes.
		].

	folder / 'manifest.ston'
		writeStreamDo:
		[ :stream |
			stream
				nextPutAll:	'[ ManifestEntrySceneRudesheim { #name : ''shape'', #path : ''shape.fbx'', #license : ''test'' } ]'.
		].

	(
		Rudesheim Scene Builder
			onManifest:	folder / 'manifest.ston'
	)
		buildInto:	folder / 'assets.soil'.

	^ folder / 'assets.soil'.
]

{ #category : 'tests' }
FbxSceneRudesheimTest >> testDatabaseKeepsPicturesEmissionAndCollisionBoxes [
	|
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.

	(
		Rudesheim Scene Store
			onPath:	self buildPictured
	)
		readDo:
		[ :catalog |
			|
				model
				material
				bodies
			|

			model :=
				catalog
					graphicsModelNamed:	'shape'.

			material := model materials first.
			bodies := model bodies.

			self
				assert:	material normalTextures size
				equals:	1.

			self
				assert:	material emissiveTextures size
				equals:	1.

			self
				assert:	material ormTextures size
				equals:	1.

			self
				assert:	material ormTextures first extent
				equals:	2 @ 2.

			self
				assert:	model textures size
				equals:	4.

			self
				assert:	material emissiveStrength
				equals:	3.

			self
				assert:	material metallic
				equals:	1.

			self
				assert:	material isMasked.

			self
				deny:	material isBlended.

			self
				assert:	bodies names size
				equals:	1.

			"a file without settings counts in centimetres"
			self
				assert:
				(
					(
						bytesClass
							floatsOf:	bodies sizes
					)
						collect:
						[ :each |
							( each * 100 ) rounded.
						]
				) asArray
				equals:	#( 1 3 2 ).

			self
				assert:
				(
					(
						bytesClass
							floatsOf:	bodies positions
					)
						collect:
						[ :each |
							( each * 100 ) rounded.
						]
				) asArray
				equals:	#( 1 3 -2 ).

			self
				assert:
				(
					bytesClass
						floatsOf:	bodies rotations
				) asArray
				equals:	#( 0.0 0.0 0.0 1.0 ).
		].
]

{ #category : 'tests' }
FbxSceneRudesheimTest >> testUnknownLayerValueKeepsItsTextAndFailsWhenUsed [
	|
		smoothing
		document
		value
	|

	smoothing :=
		self
			record:	'MappingInformationType'
			values:	#( 'ByEdge' ).

	document :=
		Rudesheim Scene Fbx Document
			onBytes:
			(
				self
					fileOf:
					(
						self
							record:	'Objects'
							values:	#(  )
							children:
							{
								smoothing
							}
					)
					connections:	#(  )
			)
			classes:	Rudesheim Scene Fbx Reader new valueClasses.

	value :=
	(
		document
			objectsNamed:	'MappingInformationType'
	) first properties first.

	self
		assert:	value text
		equals:	'ByEdge'.

	self
		should:
		[
			value Fbx
				polygonNumbers:	#( 0 )
				count:	1.
		]
		raise:	Error.
]

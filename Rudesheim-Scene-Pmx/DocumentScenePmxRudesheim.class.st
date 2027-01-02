"
A PMX 2.0 file up to its morphs, in file coordinates.
"
Class {
	#name : 'DocumentScenePmxRudesheim',
	#superclass : 'ByteStreamSceneRudesheim',
	#instVars : [
		'folder',
		'appliedMorphNames',
		'textEncoder',
		'vertexIndexSize',
		'textureIndexSize',
		'materialIndexSize',
		'boneIndexSize',
		'morphIndexSize',
		'rigidBodyIndexSize',
		'additionalCoordinateCount',
		'vertices',
		'indices',
		'textures',
		'materials',
		'bones',
		'morphs'
	],
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'instance creation' }
DocumentScenePmxRudesheim class >> onFile: aFileReference [
appliedMorphNames: aNameArray
	^ self
		onBytes:
		(
			aFileReference
				binaryReadStreamDo:
				[ :stream |
					stream upToEnd.
				]
		)
		folder:	aFileReference parent
		appliedMorphNames:	aNameArray.
]

{ #category : 'instance creation' }
DocumentScenePmxRudesheim class >> onBytes: aByteArray [
folder: aFileReference
appliedMorphNames: aNameArray
	^ self new
		setBytes:	aByteArray
		folder:	aFileReference
		appliedMorphNames:	aNameArray;
		yourself.
]

{ #category : 'initialization' }
DocumentScenePmxRudesheim >> setBytes: aByteArray [
folder: aFileReference
appliedMorphNames: aNameArray
	bytes := aByteArray.
	folder := aFileReference.
	appliedMorphNames := aNameArray.
	self read.
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultFolder [
	^ self
		error:	'folder is not set'.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> folder [
	^ folder
		ifNil:
		[
			folder := self defaultFolder.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultAppliedMorphNames [
	^ #(  ).
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> appliedMorphNames [
	^ appliedMorphNames
		ifNil:
		[
			appliedMorphNames := self defaultAppliedMorphNames.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultTextEncoder [
	^ self
		error:	'textEncoder is not set'.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> textEncoder [
	^ textEncoder
		ifNil:
		[
			textEncoder := self defaultTextEncoder.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultVertexIndexSize [
	^ self
		error:	'vertexIndexSize is not set'.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> vertexIndexSize [
	^ vertexIndexSize
		ifNil:
		[
			vertexIndexSize := self defaultVertexIndexSize.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultTextureIndexSize [
	^ self
		error:	'textureIndexSize is not set'.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> textureIndexSize [
	^ textureIndexSize
		ifNil:
		[
			textureIndexSize := self defaultTextureIndexSize.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultMaterialIndexSize [
	^ self
		error:	'materialIndexSize is not set'.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> materialIndexSize [
	^ materialIndexSize
		ifNil:
		[
			materialIndexSize := self defaultMaterialIndexSize.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultBoneIndexSize [
	^ self
		error:	'boneIndexSize is not set'.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> boneIndexSize [
	^ boneIndexSize
		ifNil:
		[
			boneIndexSize := self defaultBoneIndexSize.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultMorphIndexSize [
	^ self
		error:	'morphIndexSize is not set'.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> morphIndexSize [
	^ morphIndexSize
		ifNil:
		[
			morphIndexSize := self defaultMorphIndexSize.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultRigidBodyIndexSize [
	^ self
		error:	'rigidBodyIndexSize is not set'.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> rigidBodyIndexSize [
	^ rigidBodyIndexSize
		ifNil:
		[
			rigidBodyIndexSize := self defaultRigidBodyIndexSize.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultAdditionalCoordinateCount [
	^ self
		error:	'additionalCoordinateCount is not set'.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> additionalCoordinateCount [
	^ additionalCoordinateCount
		ifNil:
		[
			additionalCoordinateCount := self defaultAdditionalCoordinateCount.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultVertices [
	^ self
		error:	'vertices is not set'.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> vertices [
	^ vertices
		ifNil:
		[
			vertices := self defaultVertices.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultIndices [
	^ ByteArray new.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> indices [
	^ indices
		ifNil:
		[
			indices := self defaultIndices.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultTextures [
	^ #(  ).
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> textures [
	^ textures
		ifNil:
		[
			textures := self defaultTextures.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultMaterials [
	^ #(  ).
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> materials [
	^ materials
		ifNil:
		[
			materials := self defaultMaterials.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultBones [
	^ #(  ).
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> bones [
	^ bones
		ifNil:
		[
			bones := self defaultBones.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultMorphs [
	^ #(  ).
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> morphs [
	^ morphs
		ifNil:
		[
			morphs := self defaultMorphs.
		].
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> nextText [
	^ self textEncoder
		decodeBytes:
		(
			self
				next:
				(
					self
						nextSigned:	4
				)
		).
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> nextCounted: aBlockClosure [
	"a count, then as many records"
	^
	(
		1
			to:
			(
				self
					nextSigned:	4
			)
	) asArray
		collect:	aBlockClosure.
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> nextVertexIndex [
	"signed only in the widest form"
	self vertexIndexSize = 4
		ifTrue:
		[
			^ self
				nextSigned:	4.
		].

	^ self
		nextUnsigned:	self vertexIndexSize.
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> nextBoneIndex [
	^ self
		nextSigned:	self boneIndexSize.
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> nextTextureIndex [
	^ self
		nextSigned:	self textureIndexSize.
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> nextMaterialIndex [
	^ self
		nextSigned:	self materialIndexSize.
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> nextMorphIndex [
	^ self
		nextSigned:	self morphIndexSize.
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> nextToonTextureIndex [
	"the shared toon pictures have no texture of the model"
	(
		self
			nextUnsigned:	1
	) = 0
		ifTrue:
		[
			^ self nextTextureIndex.
		].

	self
		skip:	1.

	^ -1.
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> readHeader [
	|
		settings
	|

	(
		self
			next:	4
	) asString = 'PMX '
		ifFalse:
		[
			self
				error:	'not a PMX file'.
		].

	self
		skip:	4.

	settings :=
		self
			next:
			(
				self
					nextUnsigned:	1
			).

	textEncoder :=
		ZnCharacterEncoder
			newForEncoding:
			(
				#( 'utf-16le' 'utf-8' )
					at:
					(
						settings
							at:	1
					) + 1
			).

	additionalCoordinateCount :=
		settings
			at:	2.

	vertexIndexSize :=
		settings
			at:	3.

	textureIndexSize :=
		settings
			at:	4.

	materialIndexSize :=
		settings
			at:	5.

	boneIndexSize :=
		settings
			at:	6.

	morphIndexSize :=
		settings
			at:	7.

	rigidBodyIndexSize :=
		settings
			at:	8.

	"names and comments of the model"
	4
		timesRepeat:
		[
			self nextText.
		].
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> readVertices [
	|
		count
	|

	count :=
		self
			nextSigned:	4.

	vertices :=
		Rudesheim Scene PMX Vertices
			count:	count.

	0
		to:	count - 1
		do:
		[ :each |
			vertices
				readFrom:	self
				at:	each.
		].
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> readIndices [
	|
		count
		data
	|

	count :=
		self
			nextSigned:	4.

	data :=
		ByteArray
			new:	count * 4.

	0
		to:	count - 1
		do:
		[ :each |
			data
				unsignedLongAt:	each * 4 + 1
				put:	self nextVertexIndex.
		].

	indices := data.
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> textureAt: aString [
	|
		parts
	|

	parts :=
		aString
			splitOn:	$/.

	parts
		do:
		[ :each |
			(
				#( '' '..' )
					includes:	each
			)
				ifTrue:
				[
					self
						error:	'texture outside the model folder'.
				].
		].

	^ Rudesheim Scene Texture
		fromPmxImage:
		(
			(
				parts
					inject:	self folder
					into:
					[ :parent :each |
						parent / each.
					]
			)
				binaryReadStreamDo:
				[ :stream |
					stream upToEnd.
				]
		).
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> readTextures [
	textures :=
		self
			nextCounted:
			[ :each |
				self
					textureAt:
					(
						self nextText
							copyReplaceAll:	'\'
							with:	'/'
					).
			].
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> readMaterials [
	|
		start
		materialClass
	|

	materialClass := Rudesheim Scene Material.
	start := 0.

	materials :=
		self
			nextCounted:
			[ :each |
				|
					material
				|

				material :=
					materialClass
						fromPmxDocument:	self
						indexStart:	start.

				start := start + material indexCount.
				material.
			].
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> readBones [
	|
		boneClass
	|

	boneClass := Rudesheim Scene PMX Bone.

	bones :=
		self
			nextCounted:
			[ :each |
				boneClass
					readFrom:	self.
			].
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> readMorphs [
	"group morphs become the vertex moves they drive; morphs that move nothing are left out"
	|
		morphClass
		read
	|

	morphClass := Rudesheim Scene PMX Morph.

	read :=
		self
			nextCounted:
			[ :each |
				morphClass
					readFrom:	self.
			].

	morphs :=
	(
		read
			collect:
			[ :each |
				each
					expandedAmong:	read.
			]
	)
		reject:
		[ :each |
			each offsets isEmpty.
		].
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> read [
	"up to the morphs; what follows belongs to PhysicsReaderScenePmxRudesheim"
	self readHeader.
	self readVertices.
	self readIndices.
	self readTextures.
	self readMaterials.
	self readBones.
	self readMorphs.
]

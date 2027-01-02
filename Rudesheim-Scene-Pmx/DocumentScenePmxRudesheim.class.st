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
		'vertices',
		'indices',
		'textures',
		'materials',
		'bones',
		'morphs',
		'settings'
	],
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'instance creation' }
DocumentScenePmxRudesheim class >> onFile: aFileReference
appliedMorphNames: aNameArray [
	^ self
		onBytes:
		(
			aFileReference
				binaryReadStreamDo:	#upToEnd
		)
		folder:	aFileReference parent
		appliedMorphNames:	aNameArray.
]

{ #category : 'instance creation' }
DocumentScenePmxRudesheim class >> onBytes: aByteArray
folder: aFileReference
appliedMorphNames: aNameArray [
	^ self new
		setBytes:	aByteArray
		folder:	aFileReference
		appliedMorphNames:	aNameArray;
		yourself.
]

{ #category : 'initialization' }
DocumentScenePmxRudesheim >> setBytes: aByteArray
folder: aFileReference
appliedMorphNames: aNameArray [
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
	^ ZnCharacterEncoder
		newForEncoding:
		(
			#( 'utf-16le' 'utf-8' )
				at:
				(
					self settings
						at:	1
				) + 1
		).
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> textEncoder [
	^ textEncoder
		ifNil:
		[
			textEncoder := self defaultTextEncoder.
		].
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> vertexIndexSize [
	^ self settings
		at:	3.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> textureIndexSize [
	^ self settings
		at:	4.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> materialIndexSize [
	^ self settings
		at:	5.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> boneIndexSize [
	^ self settings
		at:	6.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> morphIndexSize [
	^ self settings
		at:	7.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> rigidBodyIndexSize [
	^ self settings
		at:	8.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> additionalCoordinateCount [
	^ self settings
		at:	2.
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
	|
		size
	|

	size := self vertexIndexSize.

	4 = size
		ifTrue:
		[
			^ self
				nextSigned:	4.
		].

	^ self
		nextUnsigned:	size.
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
DocumentScenePmxRudesheim >> read [
	"up to the morphs; what follows belongs to PhysicsReaderScenePmxRudesheim"
	Rudesheim Scene Section PMX all
		do:
		[ :each |
			each PMX
				readFrom:	self
				into:	self.
		].
]

{ #category : 'defaults' }
DocumentScenePmxRudesheim >> defaultSettings [
	^ self
		error:	'settings is not set'.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> settings [
	^ settings
		ifNil:
		[
			settings := self defaultSettings.
		].
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> settings: aByteArray [
	settings := aByteArray.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> vertices: aVerticesScenePmxRudesheim [
	vertices := aVerticesScenePmxRudesheim.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> indices: aByteArray [
	indices := aByteArray.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> textures: aTextureArray [
	textures := aTextureArray.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> materials: aMaterialArray [
	materials := aMaterialArray.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> bones: aBoneArray [
	bones := aBoneArray.
]

{ #category : 'accessing' }
DocumentScenePmxRudesheim >> morphs: aMorphArray [
	morphs := aMorphArray.
]

{ #category : 'reading' }
DocumentScenePmxRudesheim >> nextQuaternion [
	|
		angles
		about
	|

	angles :=
		self
			nextFloats:	3.

	about :=
	[ :axis :angle |
		|
			half
		|

		half := angle / 2.

		Rudesheim Scene Quaternion
			normalized:
			(
				axis
					collect:
					[ :each |
						each * half sin.
					]
			) ,
			{
				half cos
			}.
	].

	^
	(
		(
			(
				about
					value:	#( 0 1 0 )
					value:	angles second
			) *
			(
				about
					value:	#( 1 0 0 )
					value:	angles first
			)
		) *
		(
			about
				value:	#( 0 0 1 )
				value:	angles third
		)
	) asArray.
]

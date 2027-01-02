"
glTF 2.0. Cameras and lights are not read.
"
Class {
	#name : 'ReaderSceneGltfRudesheim',
	#superclass : 'DocumentReaderSceneRudesheim',
	#instVars : [
		'document',
		'globals',
		'skins'
	],
	#category : 'Rudesheim-Scene-Gltf-Reading',
	#package : 'Rudesheim-Scene-Gltf',
	#tag : 'Reading'
}

{ #category : 'defaults' }
ReaderSceneGltfRudesheim >> defaultDocument [
	^ self
		error:	'document is not set'.
]

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> document [
	^ document
		ifNil:
		[
			document := self defaultDocument.
		].
]

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> document: aDocumentSceneGltfRudesheim [
	document := aDocumentSceneGltfRudesheim.
]

{ #category : 'defaults' }
ReaderSceneGltfRudesheim >> defaultGlobals [
	^ self collectGlobals.
]

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> globals [
	^ globals
		ifNil:
		[
			globals := self defaultGlobals.
		].
]

{ #category : 'defaults' }
ReaderSceneGltfRudesheim >> defaultSkins [
	^ self collectSkins.
]

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> skins [
	^ skins
		ifNil:
		[
			skins := self defaultSkins.
		].
]

{ #category : 'testing' }
ReaderSceneGltfRudesheim class >> canRead: aFileReference [
	^ #( 'gltf' 'glb' )
		includes:	aFileReference extension asLowercase.
]

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> nodes [
	^ self document
		list:	'nodes'.
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim >> localOf: aDictionary [
	^ self class
		localOf:	aDictionary.
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim class >> localOf: aDictionary [
	|
		affineClass
		gltfClass
	|

	affineClass := Rudesheim Scene Affine.
	gltfClass := Rudesheim Scene Gltf.

	(
		aDictionary
			includesKey:	'matrix'
	)
		ifTrue:
		[
			^ affineClass
				columnMajor4x4:
				(
					aDictionary
						at:	'matrix'
				).
		].

	^ affineClass
		translation:
		(
			gltfClass TranslationPath
				valueOf:	aDictionary
		)
		rotation:
		(
			Rudesheim Scene Quaternion
				normalized:
				(
					gltfClass RotationPath
						valueOf:	aDictionary
				)
		)
		scaling:
		(
			gltfClass ScalePath
				valueOf:	aDictionary
		).
]

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> childrenOf: anInteger [
	^
	(
		self nodes
			at:	anInteger + 1
	)
		at:	'children'
		ifAbsent:
		[
			#(  ).
		].
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim >> collect: aNodeInteger
of: aNodeArray
under: aParentAffineSceneRudesheim
into: aGlobalDictionary [
	|
		node
		global
	|

	node :=
		aNodeArray
			at:	aNodeInteger + 1.

	global :=
		aParentAffineSceneRudesheim
			composedWith:
			(
				self
					localOf:	node
			).

	aGlobalDictionary
		at:	aNodeInteger
		put:	global.

	(
		node
			at:	'children'
			ifAbsent:
			[
				#(  ).
			]
	)
		do:
		[ :each |
			self
				collect:	each
				of:	aNodeArray
				under:	global
				into:	aGlobalDictionary.
		].
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim >> globalsOfNodes: aNodeArray [
	|
		globals
		scene
		affineClass
	|

	affineClass := Rudesheim Scene Affine.
	globals := Dictionary new.

	scene :=
	(
		self document
			list:	'scenes'
	)
		at:
		(
			self document json
				at:	'scene'
				ifAbsent:
				[
					0.
				]
		) + 1.

	(
		scene
			at:	'nodes'
	)
		do:
		[ :each |
			self
				collect:	each
				of:	aNodeArray
				under:	affineClass identity
				into:	globals.
		].

	^ globals.
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim >> collectGlobals [
	^ self
		globalsOfNodes:	self nodes.
]


{ #category : 'converting' }
ReaderSceneGltfRudesheim >> inverseBindsOf: aSkinDictionary [
	|
		values
		affineClass
	|

	affineClass := Rudesheim Scene Affine.

	(
		aSkinDictionary
			includesKey:	'inverseBindMatrices'
	)
		ifFalse:
		[
			^
			(
				aSkinDictionary
					at:	'joints'
			)
				collect:
				[ :each |
					affineClass identity.
				].
		].

	values :=
		self document
			valuesOfAccessor:
			(
				aSkinDictionary
					at:	'inverseBindMatrices'
			).

	^
	(
		0
			to:	values size // 16 - 1
	) asArray
		collect:
		[ :each |
			affineClass
				columnMajor4x4:
				(
					values
						copyFrom:	each * 16 + 1
						to:	( each + 1 ) * 16
				).
		].
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim >> collectSkins [
	|
		offset
		skinClass
	|

	offset := 0.
	skinClass := Rudesheim Scene Gltf Skin.

	^
	(
		self document
			list:	'skins'
	) asArray
		collect:
		[ :each |
			|
				joints
				inverses
				skin
			|

			joints :=
				each
					at:	'joints'.

			inverses :=
				self
					inverseBindsOf:	each.

			skin :=
				skinClass
					joints:	joints
					inverseBinds:	inverses
					bindPlacement:
					(
						(
							self globals
								at:	joints first
						)
							composedWith:	inverses first
					)
					jointOffset:	offset.

			offset := offset + joints size.
			skin.
		].
]

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> parentOfNode: anInteger [
	|
		indices
	|

	indices :=
	(
		0
			to:	self nodes size - 1
	)
		select:
		[ :each |
			(
				self
					childrenOf:	each
			)
				includes:	anInteger.
		].

	^ indices asArray.
]

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> joints [
	"the nodes of all skins, in the order of the bones"
	^ self skins
		flatCollect:
		[ :each |
			each joints.
		]
		as:	Array.
]

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> jointParentOf: anInteger [
	|
		parents
		slot
	|

	parents :=
		self
			parentOfNode:	anInteger.

	parents isEmpty
		ifTrue:
		[
			^ -1.
		].

	slot :=
		self joints
			indexOf:	parents first.

	0 < slot
		ifTrue:
		[
			^ slot - 1.
		].

	^ self
		jointParentOf:	parents first.
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim >> bones [
	|
		sourceBoneClass
	|

	sourceBoneClass := Rudesheim Scene SourceBone.

	^ self skins
		flatCollect:
		[ :skin |
			skin joints asArray
				collectWithIndex:
				[ :node :index |
					sourceBoneClass
						name:
						(
							(
								self nodes
									at:	node + 1
							)
								at:	'name'
								ifAbsent:
								[
									'joint' , ( skin jointOffset + index - 1 ) printString.
								]
						)
						parent:
						(
							self
								jointParentOf:	node
						)
						rest:
						(
							skin bindPlacement
								composedWith:
								(
									skin inverseBinds
										at:	index
								) inverse
						).
				].
		]
		as:	Array.
]

{ #category : 'reading' }
ReaderSceneGltfRudesheim >> imageBytes: anInteger [
	|
		image
	|

	image :=
	(
		self document
			list:	'images'
	)
		at:	anInteger + 1.

	(
		image
			includesKey:	'uri'
	)
		ifTrue:
		[
			^ self document
				bytesOfUri:
				(
					image
						at:	'uri'
				).
		].

	^ self document
		bytesOfView:
		(
			image
				at:	'bufferView'
		).
]

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> texture: anInteger [
	^ self textures
		at:	anInteger
		ifAbsentPut:
		[
			|
				texture
				sampler
			|

			texture :=
			(
				self document
					list:	'textures'
			)
				at:	anInteger + 1.

			sampler :=
				self
					definitionIn:	'samplers'
					referencedBy:	texture
					key:	'sampler'.

			Rudesheim Scene EncodedTexture
				bytes:
				(
					self
						imageBytes:
						(
							texture
								at:	'source'
						)
				)
				isClamped:
					33071 =
					(
						sampler
							at:	'wrapS'
							ifAbsent:
							[
								10497.
							]
					)
				isMipmapped:
					9984 <=
					(
						sampler
							at:	'minFilter'
							ifAbsent:
							[
								9987.
							]
					).
		].
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim >> materialOf: aPrimitiveDictionary
size: aSizeInteger [
	|
		definition
	|

	definition :=
		self
			definitionIn:	'materials'
			referencedBy:	aPrimitiveDictionary
			key:	'material'.

	^ Rudesheim Scene Material
		fromGltfReader:	self
		definition:	definition
		indexCount:	aSizeInteger.
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim >> partOf: aPrimitiveDictionary
mesh: aMeshDictionary
node: aNodeInteger [
	|
		part
		attributes
		indices
		sceneNamespace
		nodeDefinition
		skinned
		skin
	|

	sceneNamespace := Rudesheim Scene.

	4 =
	(
		aPrimitiveDictionary
			at:	'mode'
			ifAbsent:
			[
				4.
			]
	)
		ifFalse:
		[
			self
				error:	'only triangle lists are supported'.
		].

	part := sceneNamespace SourcePart new.

	part
		placement:
		(
			self globals
				at:	aNodeInteger
		).

	attributes := Rudesheim Scene Attribute geometric.

	nodeDefinition :=
		self nodes
			at:	aNodeInteger + 1.

	skinned :=
		nodeDefinition
			includesKey:	'skin'.

	skinned
		ifTrue:
		[
			skin :=
				self skins
					at:
					(
						nodeDefinition
							at:	'skin'
					) + 1.

			part
				placement:	skin bindPlacement.

			attributes := Rudesheim Scene Attribute all.
		].

	part
		writeAttributes:	attributes
		reading:
		[ :each |
			each Gltf
				read:
				(
					aPrimitiveDictionary
						at:	'attributes'
				)
				in:	self document.
		].

	skinned
		ifTrue:
		[
			part
				jointIndices:
				(
					skin
						numberedJoints:	part jointIndices
				).
		].

	indices :=
	(
		0
			to:	part vertexCount - 1
	) asArray.

	(
		aPrimitiveDictionary
			includesKey:	'indices'
	)
		ifTrue:
		[
			indices :=
				self document
					valuesOfAccessor:
					(
						aPrimitiveDictionary
							at:	'indices'
					).
		].

	^ part
		indices:
		(
			sceneNamespace Bytes
				bytesOfIntegers:	indices
		);
		materials:
		{
			self
				materialOf:	aPrimitiveDictionary
				size:	indices size
		};
		morphs:
		(
			self
				morphsOf:	aPrimitiveDictionary
				names:
				(
					self
						morphNamesOf:	aMeshDictionary
				)
		);
		yourself.
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim >> parts [
	|
		meshNodes
	|

	meshNodes :=
		self globals keys asArray sorted
			select:
			[ :each |
				(
					self nodes
						at:	each + 1
				)
					includesKey:	'mesh'.
			].

	^ meshNodes
		flatCollect:
		[ :node |
			|
				mesh
			|

			mesh :=
			(
				self document
					list:	'meshes'
			)
				at:
				(
					(
						self nodes
							at:	node + 1
					)
						at:	'mesh'
				) + 1.

			(
				mesh
					at:	'primitives'
			) asArray
				collect:
				[ :each |
					self
						partOf:	each
						mesh:	mesh
						node:	node.
				].
		].
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim >> morphNamesOf: aMeshDictionary [
	|
		names
		targets
	|

	names :=
	(
		aMeshDictionary
			at:	'extras'
			ifAbsent:
			[
				Dictionary new.
			]
	)
		at:	'targetNames'
		ifAbsent:
		[
			#(  ).
		].

	targets :=
	(
		aMeshDictionary
			at:	'primitives'
	) first
		at:	'targets'
		ifAbsent:
		[
			#(  ).
		].

	^
	(
		1
			to:	targets size
	) asArray
		collect:
		[ :each |
			names
				at:	each
				ifAbsent:
				[
					'target' , ( each - 1 ) printString.
				].
		].
]

{ #category : 'reading' }
ReaderSceneGltfRudesheim >> open: aSourceFileReference [
	self
		document:
		(
			Rudesheim Scene Gltf Document
				onFile:	aSourceFileReference
		).

	(
		self document
			list:	'extensionsRequired'
	) isEmpty
		ifFalse:
		[
			self
				error:
					'required extensions are not supported: ' ,
					(
						self document
							list:	'extensionsRequired'
					) printString.
		].
]

{ #category : 'reading' }
ReaderSceneGltfRudesheim >> convention [
	^ self class convention.
]

{ #category : 'reading' }
ReaderSceneGltfRudesheim class >> convention [
	^ Rudesheim Scene Convention
		isColorLinear:	true.
]

{ #category : 'reading' }
ReaderSceneGltfRudesheim >> readMotion: aSourceFileReference
entry: aSourceManifestMotionEntrySceneRudesheim [
	|
		animations
		index
	|

	self
		open:	aSourceFileReference.

	animations :=
		self document
			list:	'animations'.

	index := aSourceManifestMotionEntrySceneRudesheim animationIndex.

	index < animations size
		ifFalse:
		[
			self
				error:	'there is no animation ' , index printString.
		].

	^
	(
		Rudesheim Scene Gltf SourceMotion
			fromReader:	self
			animation:
			(
				animations
					at:	index + 1
			)
	)
		checkMovesOnlySkeleton;
		yourself.
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim >> normalDeltasOf: aTargetDictionary [
	|
		normal
	|

	normal := Rudesheim Scene Attribute Normal Gltf.

	(
		aTargetDictionary
			includesKey:	normal key
	)
		ifFalse:
		[
			^ ByteArray new.
		].

	^ normal
		read:	aTargetDictionary
		in:	self document.
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim >> morphsOf: aPrimitiveDictionary
names: aNameArray [
	|
		bytesClass
		morphClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.
	morphClass := sceneNamespace Morph.

	^
	(
		aPrimitiveDictionary
			at:	'targets'
			ifAbsent:
			[
				#(  ).
			]
	)
		collectWithIndex:
		[ :target :index |
			|
				deltas
			|

			deltas :=
				Rudesheim Scene Attribute Position Gltf
					read:	target
					in:	self document.

			morphClass
				name:
				(
					aNameArray
						at:	index
				)
				vertexIndices:
				(
					bytesClass
						bytesOfIntegers:
						(
							0
								to:	deltas size // 12 - 1
						)
				)
				deltas:	deltas
				normalDeltas:
				(
					self
						normalDeltasOf:	target
				).
		].
]

{ #category : 'reading' }
ReaderSceneGltfRudesheim >> definitionIn: aListNameString
referencedBy: aDictionary
key: aKeyString [
	"an empty one when there is no reference"
	(
		aDictionary
			includesKey:	aKeyString
	)
		ifFalse:
		[
			^ Dictionary new.
		].

	^
	(
		self document
			list:	aListNameString
	)
		at:
		(
			aDictionary
				at:	aKeyString
		) + 1.
]

{ #category : 'reading' }
ReaderSceneGltfRudesheim >> texturesOf: aDictionary
key: aKeyString [
	"empty or one element"
	(
		aDictionary
			includesKey:	aKeyString
	)
		ifFalse:
		[
			^ #(  ).
		].

	^
	{
		self
			texture:
			(
				(
					aDictionary
						at:	aKeyString
				)
					at:	'index'
			)
	}.
]

{ #category : 'reading' }
ReaderSceneGltfRudesheim >> ormTexturesOf: aDefinitionDictionary
physical: aPhysicalDictionary [
	"one picture holding both is taken as it is"
	|
		occlusions
		surfaces
	|

	occlusions :=
		self
			texturesOf:	aDefinitionDictionary
			key:	'occlusionTexture'.

	surfaces :=
		self
			texturesOf:	aPhysicalDictionary
			key:	'metallicRoughnessTexture'.

	occlusions , surfaces
		ifEmpty:
		[
			^ #(  ).
		].

	occlusions = surfaces
		ifTrue:
		[
			^ surfaces.
		].

	^
	{
		Rudesheim Scene Gltf OrmTexture
			occlusions:	occlusions
			metallicRoughnesses:	surfaces
	}.
]

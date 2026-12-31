"
glTF 2.0. Cameras, lights and the metallic roughness values are not read.
"
Class {
	#name : 'ReaderSceneGltfRudesheim',
	#superclass : 'ReaderSceneRudesheim',
	#instVars : [
		'document',
		'globals',
		'textures',
		'bindPlacement'
	],
	#category : 'Rudesheim-SceneGltf-Reading',
	#package : 'Rudesheim-SceneGltf',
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
ReaderSceneGltfRudesheim >> defaultTextures [
	^ Dictionary new.
]

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> textures [
	^ textures
		ifNil:
		[
			textures := self defaultTextures.
		].
]

{ #category : 'defaults' }
ReaderSceneGltfRudesheim >> defaultBindPlacement [
	^ self collectBindPlacement.
]

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> bindPlacement [
	^ bindPlacement
		ifNil:
		[
			bindPlacement := self defaultBindPlacement.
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
		scalePathGltfClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	affineClass := sceneNamespace Affine.
	gltfClass := sceneNamespace Gltf.
	scalePathGltfClass := gltfClass ScalePath.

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

	^
	(
		(
			sceneNamespace Quaternion
				normalized:
				(
					gltfClass RotationPath
						valueOf:	aDictionary
				)
		)
			asAffineWithTranslation:
			(
				gltfClass TranslationPath
					valueOf:	aDictionary
			)
	)
		composedWith:
		(
			affineClass
				scaleX:
				(
					scalePathGltfClass
						valueOf:	aDictionary
				) first
				y:
				(
					scalePathGltfClass
						valueOf:	aDictionary
				) second
				z:
				(
					scalePathGltfClass
						valueOf:	aDictionary
				) third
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

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> skin [
	^
	(
		self document
			list:	'skins'
	) first.
]

{ #category : 'accessing' }
ReaderSceneGltfRudesheim >> inverseBinds [
	|
		values
		affineClass
	|

	affineClass := Rudesheim Scene Affine.

	(
		self skin
			includesKey:	'inverseBindMatrices'
	)
		ifFalse:
		[
			^
			(
				self skin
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
				self skin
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
ReaderSceneGltfRudesheim >> collectBindPlacement [
	^
	(
		self globals
			at:
			(
				self skin
					at:	'joints'
			) first
	)
		composedWith:	self inverseBinds first.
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
	(
		self skin
			at:	'joints'
	)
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
		inverses
		sourceBoneClass
	|

	sourceBoneClass := Rudesheim Scene SourceBone.

	(
		self document
			list:	'skins'
	) isEmpty
		ifTrue:
		[
			^ #(  ).
		].

	1 <
	(
		self document
			list:	'skins'
	) size
		ifTrue:
		[
			Error
				signal:	'more than one skin is not supported'.
		].

	inverses := self inverseBinds.

	^
	(
		self skin
			at:	'joints'
	)
		collectWithIndex:
		[ :node :index |
			sourceBoneClass new
				name:
				(
					(
						self nodes
							at:	node + 1
					)
						at:	'name'
						ifAbsent:
						[
							'joint' , ( index - 1 ) printString.
						]
				);
				parent:
				(
					self
						jointParentOf:	node
				);
				rest:
				(
					self bindPlacement
						composedWith:
						(
							inverses
								at:	index
						) inverse
				);
				yourself.
		].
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

			sampler := Dictionary new.

			(
				texture
					includesKey:	'sampler'
			)
				ifTrue:
				[
					sampler :=
					(
						self document
							list:	'samplers'
					)
						at:
						(
							texture
								at:	'sampler'
						) + 1.
				].

			Rudesheim Scene EncodedTexture new
				bytes:
				(
					self
						imageBytes:
						(
							texture
								at:	'source'
						)
				);
				isClamped:
					33071 =
					(
						sampler
							at:	'wrapS'
							ifAbsent:
							[
								10497.
							]
					);
				isMipmapped:
					9984 <=
					(
						sampler
							at:	'minFilter'
							ifAbsent:
							[
								9987.
							]
					);
				yourself.
		].
]

{ #category : 'converting' }
ReaderSceneGltfRudesheim >> materialOf: aPrimitiveDictionary
size: aSizeInteger [
	|
		definition
		physical
		material
	|

	definition := Dictionary new.

	(
		aPrimitiveDictionary
			includesKey:	'material'
	)
		ifTrue:
		[
			definition :=
			(
				self document
					list:	'materials'
			)
				at:
				(
					aPrimitiveDictionary
						at:	'material'
				) + 1.
		].

	physical :=
		definition
			at:	'pbrMetallicRoughness'
			ifAbsent:
			[
				Dictionary new.
			].

	material :=
		Rudesheim Scene Material new
			name:
			(
				definition
					at:	'name'
					ifAbsent:
					[
						''.
					]
			);
			indexCount:	aSizeInteger;
			diffuse:
			(
				physical
					at:	'baseColorFactor'
					ifAbsent:
					[
						#( 1 1 1 1 ).
					]
			);
			isDoubleSided:
			(
				definition
					at:	'doubleSided'
					ifAbsent:
					[
						false.
					]
			);
			yourself.

	(
		physical
			includesKey:	'baseColorTexture'
	)
		ifTrue:
		[
			material
				baseTextures:
				{
					self
						texture:
						(
							(
								physical
									at:	'baseColorTexture'
							)
								at:	'index'
						)
				}.
		].

	^ material.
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
			Error
				signal:	'only triangle lists are supported'.
		].

	part := sceneNamespace SourcePart new.

	part
		placement:
		(
			self globals
				at:	aNodeInteger
		).

	attributes := Rudesheim Scene Attribute geometric.

	(
		(
			self nodes
				at:	aNodeInteger + 1
		)
			includesKey:	'skin'
	)
		ifTrue:
		[
			part
				placement:	self bindPlacement.

			attributes := Rudesheim Scene Attribute all.
		].

	attributes
		do:
		[ :each |
			each SourcePart
				write:
				(
					each Gltf
						read:
						(
							aPrimitiveDictionary
								at:	'attributes'
						)
						in:	self document
				)
				to:	part.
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
		parts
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

	parts := OrderedCollection new.

	meshNodes
		do:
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
			)
				do:
				[ :each |
					parts
						add:
						(
							self
								partOf:	each
								mesh:	mesh
								node:	node
						).
				].
		].

	^ parts asArray.
]

{ #category : 'reading' }
ReaderSceneGltfRudesheim >> read: aSourceFileReference
entry: aSourceManifestEntrySceneRudesheim [
	self
		open:	aSourceFileReference.

	^ Rudesheim Scene SourceModel new
		convention:	self convention;
		parts:	self parts;
		bones:	self bones;
		yourself.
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
			Error
				signal:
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
	^ Rudesheim Scene Convention new
		isColorLinear:	true;
		yourself.
]

{ #category : 'reading' }
ReaderSceneGltfRudesheim >> readMotion: aSourceFileReference
entry: aSourceManifestMotionEntrySceneRudesheim [
	|
		animations
		index
		gltfClass
	|

	gltfClass := Rudesheim Scene Gltf.

	self
		open:	aSourceFileReference.

	animations :=
		self document
			list:	'animations'.

	index := aSourceManifestMotionEntrySceneRudesheim animationIndex.

	index < animations size
		ifFalse:
		[
			Error
				signal:	'there is no animation ' , index printString.
		].

	^
	(
		gltfClass SourceMotion new
			convention:	self convention;
			bones:	self bones;
			reader:	self;
			channels:
			(
				gltfClass Channel
					allOf:
					(
						animations
							at:	index + 1
					)
					in:	self document
			);
			yourself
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

			morphClass new
				name:
				(
					aNameArray
						at:	index
				);
				vertexIndices:
				(
					bytesClass
						bytesOfIntegers:
						(
							0
								to:	deltas size // 12 - 1
						)
				);
				deltas:	deltas;
				normalDeltas:
				(
					self
						normalDeltasOf:	target
				);
				yourself.
		].
]

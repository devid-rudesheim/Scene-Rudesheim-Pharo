"
Reads the meshes, materials and their pictures of a static FBX model (Y up, facing +Z). Collision boxes (UBX_) are not drawn but answered as static box bodies, and there are no bones.
"
Class {
	#name : 'ReaderSceneFbxRudesheim',
	#superclass : 'DocumentReaderSceneRudesheim',
	#instVars : [
		'document',
		'file',
		'values'
	],
	#category : 'Rudesheim-Scene-Fbx-Reader',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Reader'
}

{ #category : 'testing' }
ReaderSceneFbxRudesheim class >> canRead: aFileReference [
	^ aFileReference extension asLowercase = 'fbx'.
]

{ #category : 'defaults' }
ReaderSceneFbxRudesheim >> defaultDocument [
	^ self
		error:	'document is not set'.
]

{ #category : 'accessing' }
ReaderSceneFbxRudesheim >> document [
	^ document
		ifNil:
		[
			document := self defaultDocument.
		].
]

{ #category : 'defaults' }
ReaderSceneFbxRudesheim >> defaultFile [
	^ self
		error:	'file is not set'.
]

{ #category : 'accessing' }
ReaderSceneFbxRudesheim >> file [
	^ file
		ifNil:
		[
			file := self defaultFile.
		].
]

{ #category : 'reading' }
ReaderSceneFbxRudesheim >> open: aFileReference [
	file := aFileReference.

	document :=
		Rudesheim Scene Fbx Document
			onFile:	aFileReference
			source:	self.

	self checkAxes.
]

{ #category : 'reading' }
ReaderSceneFbxRudesheim >> defaultValues [
	"record name -> string of the file -> class"
	|
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	^
	{
		sceneNamespace Mapping.
		sceneNamespace Reference
	}
		collect:
		[ :each |
			each Fbx recordName ->
			(
				each all
					collect:
					[ :value |
						value Fbx key -> value.
					]
					as:	Dictionary
			).
		]
		as:	Dictionary.
]

{ #category : 'accessing' }
ReaderSceneFbxRudesheim >> values [
	^ values
		ifNil:
		[
			values := self defaultValues.
		].
]

{ #category : 'accessing' }
ReaderSceneFbxRudesheim >> unsupported [
	"what keeps a string that has no value"
	^ Rudesheim Scene Fbx Unsupported.
]

{ #category : 'testing' }
ReaderSceneFbxRudesheim >> checkAxes [
	|
		isExpected
	|

	isExpected :=
		#( #('UpAxis' 1) #('UpAxisSign' 1) #('FrontAxis' 2) #('FrontAxisSign' 1) #('CoordAxis' 0) #('CoordAxisSign' 1) )
			allSatisfy:
			[ :each |
				(
					self document
						setting:	each first
						ifAbsent:
						[
							each second.
						]
				) = each second.
			].

	isExpected
		ifFalse:
		[
			self
				error:	'only Y up, +Z front FBX files are supported'.
		].
]

{ #category : 'accessing' }
ReaderSceneFbxRudesheim >> convention [
	"UnitScaleFactor counts centimetres per unit; the scene counts in metres"
	^ Rudesheim Scene Convention
		unit:
		(
			self document
				setting:	'UnitScaleFactor'
				ifAbsent:
				[
					1.
				]
		) / 100
		isColorLinear:	true.
]

{ #category : 'accessing' }
ReaderSceneFbxRudesheim >> bones [
	^ #(  ).
]

{ #category : 'accessing' }
ReaderSceneFbxRudesheim >> models [
	"without the collision boxes"
	^
	(
		self document
			objectsNamed:	'Model'
	)
		reject:
		[ :each |
			each objectName
				beginsWith:	'UBX_'.
		].
]

{ #category : 'accessing' }
ReaderSceneFbxRudesheim >> parts [
	^ self models
		flatCollect:
		[ :each |
			self
				partsOf:	each.
		].
]

{ #category : 'accessing' }
ReaderSceneFbxRudesheim >> childrenOf: anIdInteger
among: aCollection [
	"the records of aCollection connected under anIdInteger, in connection order"
	|
		byId
	|

	byId :=
	(
		aCollection
			collect:
			[ :each |
				each id -> each.
			]
	) asDictionary.

	^
	(
		self document connections
			select:
			[ :each |
				each third = anIdInteger.
			]
	)
		select:
		[ :each |
			byId
				includesKey:	each second.
		]
		thenCollect:
		[ :each |
			byId
				at:	each second.
		].
]

{ #category : 'converting' }
ReaderSceneFbxRudesheim >> partsOf: aNodeSceneFbxRudesheim [
	|
		materials
		placement
		geometries
		sourcePartClass
	|

	sourcePartClass := Rudesheim Scene SourcePart.

	materials :=
		self
			childrenOf:	aNodeSceneFbxRudesheim id
			among:
			(
				self document
					objectsNamed:	'Material'
			).

	geometries :=
		self
			childrenOf:	aNodeSceneFbxRudesheim id
			among:
			(
				self document
					objectsNamed:	'Geometry'
			).

	placement :=
		self
			placementOf:	aNodeSceneFbxRudesheim.

	^ geometries
		flatCollect:
		[ :each |
			|
				mesh
			|

			mesh :=
				Rudesheim Scene Fbx Mesh
					on:	each.

			mesh trianglesByMaterial associations asArray
				collect:
				[ :association |
					sourcePartClass
						fromFbxMesh:	mesh
						corners:	association value
						placement:	placement
						material:
						(
							Rudesheim Scene Material
								fromFbxReader:	self
								material:
								(
									materials
										at:	association key + 1
								)
								indexCount:	association value size
						).
				].
		].
]

{ #category : 'converting' }
ReaderSceneFbxRudesheim >> placementOf: aNodeSceneFbxRudesheim [
	"the model's own transform after those of the models it hangs under"
	|
		parents
	|

	parents :=
	(
		self document
			objectsNamed:	'Model'
	)
		select:
		[ :each |
			self document connections
				anySatisfy:
				[ :connection |
					connection second = aNodeSceneFbxRudesheim id & ( connection third = each id ).
				].
		].

	^ parents
		inject:
		(
			self
				localOf:	aNodeSceneFbxRudesheim
		)
		into:
		[ :inner :each |
			(
				self
					placementOf:	each
			)
				composedWith:	inner.
		].
]

{ #category : 'converting' }
ReaderSceneFbxRudesheim >> localOf: aNodeSceneFbxRudesheim [
	"translation after rotation (x, then y, then z) after scaling"
	|
		rotation
		quaternionClass
		turns
	|

	self
		checkTransformOf:	aNodeSceneFbxRudesheim.

	quaternionClass := Rudesheim Scene Quaternion.

	rotation :=
		aNodeSceneFbxRudesheim
			property:	'Lcl Rotation'
			ifAbsent:
			[
				#( 0 0 0 ).
			].

	turns :=
		#( #(1 0 0) #(0 1 0) #(0 0 1) )
			with:	rotation asArray
			collect:
			[ :axis :degrees |
				quaternionClass
					axis:	axis
					angle:	degrees degreesToRadians.
			].

	^ Rudesheim Scene Affine
		translation:
		(
			aNodeSceneFbxRudesheim
				property:	'Lcl Translation'
				ifAbsent:
				[
					#( 0 0 0 ).
				]
		)
		rotation:	turns third * turns second * turns first
		scaling:
		(
			aNodeSceneFbxRudesheim
				property:	'Lcl Scaling'
				ifAbsent:
				[
					#( 1 1 1 ).
				]
		).
]

{ #category : 'testing' }
ReaderSceneFbxRudesheim >> checkTransformOf: aNodeSceneFbxRudesheim [
	#( 'PreRotation' 'PostRotation' 'RotationOffset' 'RotationPivot' 'ScalingOffset' 'ScalingPivot' 'GeometricTranslation' 'GeometricRotation' )
		detect:
		[ :each |
			(
				(
					aNodeSceneFbxRudesheim
						property:	each
						ifAbsent:
						[
							#( 0 0 0 ).
						]
				)
					allSatisfy:
					[ :value |
						value isZero.
					]
			) not.
		]
		ifFound:
		[ :each |
			self
				error:	each , ' is not supported'.
		].
]

{ #category : 'converting' }
ReaderSceneFbxRudesheim >> linksOf: aNodeSceneFbxRudesheim
property: aString [
	"the connections that feed this property of the material"
	^ self document connections
		select:
		[ :each |
			each third = aNodeSceneFbxRudesheim id & ( each last = aString ).
		].
]

{ #category : 'testing' }
ReaderSceneFbxRudesheim >> isLinked: aNodeSceneFbxRudesheim
property: aString [
	^
	(
		self
			linksOf:	aNodeSceneFbxRudesheim
			property:	aString
	) isEmpty not.
]

{ #category : 'converting' }
ReaderSceneFbxRudesheim >> texturesOf: aNodeSceneFbxRudesheim
property: aString [
	"empty, or the one picture linked to the property"
	|
		textureNodes
	|

	textureNodes :=
		self document
			objectsNamed:	'Texture'.

	^
	(
		self
			linksOf:	aNodeSceneFbxRudesheim
			property:	aString
	) asArray
		flatCollect:
		[ :each |
			textureNodes
				select:
				[ :textureNode |
					textureNode id = each second.
				]
				thenCollect:
				[ :textureNode |
					self
						textureAt:
						(
							self
								fileNameOf:	textureNode
						).
				].
		].
]

{ #category : 'converting' }
ReaderSceneFbxRudesheim >> ormTexturesOf: aNodeSceneFbxRudesheim [
	"FBX has no place for occlusion, roughness and metallic: packs put them in X_ORM beside X_BaseColor"
	|
		textureNodes
		names
	|

	textureNodes :=
		self document
			objectsNamed:	'Texture'.

	names :=
	(
		self
			linksOf:	aNodeSceneFbxRudesheim
			property:	'DiffuseColor'
	) asArray
		flatCollect:
		[ :each |
			textureNodes
				select:
				[ :textureNode |
					textureNode id = each second.
				]
				thenCollect:
				[ :textureNode |
					self
						fileNameOf:	textureNode.
				].
		].

	^
	(
		names
			select:
			[ :each |
				each
					includesSubstring:	'_BaseColor.'.
			]
			thenCollect:
			[ :each |
				each
					copyReplaceAll:	'_BaseColor.'
					with:	'_ORM.'.
			]
	)
		select:
		[ :each |
			(
				self
					textureFilesNamed:	each
			) isEmpty not.
		]
		thenCollect:
		[ :each |
			self
				textureAt:	each.
		].
]

{ #category : 'converting' }
ReaderSceneFbxRudesheim >> fileNameOf: aNodeSceneFbxRudesheim [
	"of the path the exporter stored, only the last part is of use"
	^
	(
		(
			aNodeSceneFbxRudesheim
				valueOf:	'RelativeFilename'
		) asByteArray utf8Decoded
			findTokens:	'/\\'
	) last.
]

{ #category : 'converting' }
ReaderSceneFbxRudesheim >> textureAt: aString [
	^ self textures
		at:	aString
		ifAbsentPut:
		[
			Rudesheim Scene EncodedTexture
				bytes:
				(
					(
						self
							textureFileNamed:	aString
					)
						binaryReadStreamDo:
						[ :stream |
							stream upToEnd.
						]
				)
				isClamped:	false
				isMipmapped:	true.
		].
]

{ #category : 'private' }
ReaderSceneFbxRudesheim >> textureFilesNamed: aString [
	"the files of that name beside the model or in a Textures folder"
	^
	{
		( self file parent / aString ).
		( self file parent / 'Textures' / aString ).
		( self file parent parent / 'Textures' / aString )
	}
		select:
		[ :each |
			each isFile.
		].
]

{ #category : 'private' }
ReaderSceneFbxRudesheim >> textureFileNamed: aString [
	^
	(
		self
			textureFilesNamed:	aString
	)
		at:	1
		ifAbsent:
		[
			self
				error:	'no picture ' , aString , ' for ' , self file basename.
		].
]

{ #category : 'converting' }
ReaderSceneFbxRudesheim >> collisionModels [
	^
	(
		self document
			objectsNamed:	'Model'
	)
		select:
		[ :each |
			each objectName
				beginsWith:	'UBX_'.
		].
]

{ #category : 'converting' }
ReaderSceneFbxRudesheim >> cornersOf: aNodeSceneFbxRudesheim [
	"the vertices of the model's meshes, placed"
	|
		placement
		meshClass
		positionClass
	|

	placement :=
		self
			placementOf:	aNodeSceneFbxRudesheim.

	meshClass := Rudesheim Scene Fbx Mesh.
	positionClass := Rudesheim Scene Attribute Position Fbx.

	^
	(
		self
			childrenOf:	aNodeSceneFbxRudesheim id
			among:
			(
				self document
					objectsNamed:	'Geometry'
			)
	)
		flatCollect:
		[ :each |
			|
				mesh
			|

			mesh :=
				meshClass
					on:	each.

			(
				0
					to:	mesh positions size // 3 - 1
			) asArray
				collect:
				[ :index |
					placement
						transformPoint:
						(
							positionClass
								valueAt:	index
								in:	mesh
						).
				].
		].
]

{ #category : 'converting' }
ReaderSceneFbxRudesheim >> boxOf: aNodeSceneFbxRudesheim [
	"lowest and highest corner; only boxes along the axes can be told by these"
	|
		corners
		lowest
		highest
	|

	corners :=
		self
			cornersOf:	aNodeSceneFbxRudesheim.

	lowest :=
	(
		1
			to:	3
	) asArray
		collect:
		[ :axis |
			(
				corners
					collect:
					[ :each |
						each
							at:	axis.
					]
			) min.
		].

	highest :=
	(
		1
			to:	3
	) asArray
		collect:
		[ :axis |
			(
				corners
					collect:
					[ :each |
						each
							at:	axis.
					]
			) max.
		].

	(
		corners
			allSatisfy:
			[ :each |
				(
					1
						to:	3
				)
					allSatisfy:
					[ :axis |
						(
							each
								at:	axis
						) -
						(
							lowest
								at:	axis
						) <= 1e-4 |
						(
							(
								highest
									at:	axis
							) -
							(
								each
									at:	axis
							) <= 1e-4
						).
					].
			]
	)
		ifFalse:
		[
			self
				error:	aNodeSceneFbxRudesheim objectName , ' is not a box along the axes'.
		].

	^
	{
		lowest.
		highest
	}.
]

{ #category : 'converting' }
ReaderSceneFbxRudesheim >> bodies [
	^ Rudesheim Scene BodiesPhysics
		fromFbxReader:	self.
]

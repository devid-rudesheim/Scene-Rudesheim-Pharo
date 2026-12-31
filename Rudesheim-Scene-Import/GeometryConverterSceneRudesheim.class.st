"
Joins the parts into one vertex and index list in the target coordinates.
"
Class {
	#name : 'GeometryConverterSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'sourceModel',
		'usedBones',
		'slotsByBone'
	],
	#category : 'Rudesheim-Scene-Import-Convert',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Convert'
}

{ #category : 'defaults' }
GeometryConverterSceneRudesheim >> defaultSourceModel [
	^ self
		error:	'sourceModel is not set'.
]

{ #category : 'accessing' }
GeometryConverterSceneRudesheim >> sourceModel [
	^ sourceModel
		ifNil:
		[
			sourceModel := self defaultSourceModel.
		].
]

{ #category : 'defaults' }
GeometryConverterSceneRudesheim >> defaultUsedBones [
	^ self collectUsedBones.
]

{ #category : 'accessing' }
GeometryConverterSceneRudesheim >> usedBones [
	^ usedBones
		ifNil:
		[
			usedBones := self defaultUsedBones.
		].
]

{ #category : 'defaults' }
GeometryConverterSceneRudesheim >> defaultSlotsByBone [
	^ self collectSlots.
]

{ #category : 'accessing' }
GeometryConverterSceneRudesheim >> slotsByBone [
	^ slotsByBone
		ifNil:
		[
			slotsByBone := self defaultSlotsByBone.
		].
]

{ #category : 'instance creation' }
GeometryConverterSceneRudesheim class >> on: aSourceModelSceneRudesheim [
	^ self new
		setSourceModel:	aSourceModelSceneRudesheim;
		yourself.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> collectUsedBones [
	|
		used
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.

	used :=
	(
		self sourceModel parts
			flatCollect:
			[ :part |
				(
					(
						bytesClass
							floatsOf:	part jointWeights
					)
						with:
						(
							bytesClass
								unsignedShortsOf:	part jointIndices
						)
						collect:
						[ :weight :joint |
							weight -> joint.
						]
				)
					select:
					[ :each |
						0 < each key.
					]
					thenCollect:
					[ :each |
						each value.
					].
			]
	) asSet.

	^ used asArray sorted.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> collectSlots [
	|
		bones
	|

	bones := self usedBones.

	^ Dictionary
		newFromKeys:	bones
		andValues:
		(
			0
				to:	bones size - 1
		) asArray.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> transformOf: aSourcePartSceneRudesheim [
	^ self sourceModel convention conversion
		composedWith:	aSourcePartSceneRudesheim placement.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> attributeOf: anAttributeSceneRudesheim [
	^ ByteArray
		streamContents:
		[ :stream |
			self sourceModel parts
				do:
				[ :each |
					stream
						nextPutAll:
						(
							anAttributeSceneRudesheim SourcePart
								read:	each
						).
				].
		].
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> vectorsOf: anAttributeSceneRudesheim
with: aTransformBlockClosure [
	|
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.

	^ bytesClass
		bytesOfFloats:
		(
			self sourceModel parts asArray
				flatCollect:
				[ :part |
					|
						transform
					|

					transform :=
						self
							transformOf:	part.

					(
						bytesClass
							vectorsOf:
							(
								anAttributeSceneRudesheim SourcePart
									read:	part
							)
							size:	3
					)
						flatCollect:
						[ :each |
							aTransformBlockClosure
								value:	transform
								value:	each.
						].
				]
		).
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> jointIndices [
	|
		joints
		weights
		bytesClass
		attributeClass
	|

	bytesClass := Rudesheim Scene Bytes.
	attributeClass := Rudesheim Scene Attribute.

	joints :=
		bytesClass
			unsignedShortsOf:
			(
				self
					attributeOf:	attributeClass JointIndex
			).

	weights :=
		bytesClass
			floatsOf:
			(
				self
					attributeOf:	attributeClass JointWeight
			).

	^ bytesClass
		bytesOfShorts:
		(
			joints
				with:	weights
				collect:
				[ :joint :weight |
					|
						slot
					|

					slot := 0.

					0 < weight
						ifTrue:
						[
							slot :=
								self slotsByBone
									at:	joint.
						].

					slot.
				]
		).
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> vertices [
	|
		vertices
	|

	vertices :=
		Rudesheim Scene Vertices
			count:
			(
				self sourceModel parts
					inject:	0
					into:
					[ :sum :each |
						sum + each vertexCount.
					]
			)
			edgeScales:	self edgeScales
			sphericalDeform:	self sphericalDeform.

	Rudesheim Scene Attribute all
		do:
		[ :each |
			each Vertices
				write:
				(
					each SourcePart
						convertedBy:	self
				)
				to:	vertices.
		].

	^ vertices.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> indicesOf: aSourcePartSceneRudesheim
from: aFirstVertexInteger [
	|
		indices
		isFlipped
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.

	isFlipped :=
	(
		self
			transformOf:	aSourcePartSceneRudesheim
	) determinant < 0.

	self sourceModel convention isFrontClockwise
		ifTrue:
		[
			isFlipped := isFlipped not.
		].

	indices :=
	(
		bytesClass
			unsignedLongsOf:	aSourcePartSceneRudesheim indices
	)
		collect:
		[ :each |
			each + aFirstVertexInteger.
		].

	isFlipped
		ifTrue:
		[
			1
				to:	indices size
				by:	3
				do:
				[ :index |
					indices
						swap:	index + 1
						with:	index + 2.
				].
		].

	^ bytesClass
		bytesOfIntegers:	indices.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> indices [
	|
		firstVertex
	|

	firstVertex := 0.

	^ ByteArray
		streamContents:
		[ :stream |
			self sourceModel parts
				do:
				[ :part |
					stream
						nextPutAll:
						(
							self
								indicesOf:	part
								from:	firstVertex
						).

					firstVertex := firstVertex + part vertexCount.
				].
		].
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> texturesOf: anArray [
	^ self class
		texturesOf:	anArray.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim class >> texturesOf: anArray [
	^ anArray
		collect:
		[ :each |
			each asTextureSceneRudesheim.
		].
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> materialOf: aSourceMaterialSceneRudesheim
from: aFirstIndexInteger [
	^ aSourceMaterialSceneRudesheim copy
		setConvertedBy:	self
		from:	aFirstIndexInteger;
		yourself.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> materials [
	|
		firstIndex
	|

	firstIndex := 0.

	^ self sourceModel parts asArray
		flatCollect:
		[ :part |
			|
				materials
			|

			materials :=
				part materials asArray
					collect:
					[ :each |
						self
							materialOf:	each
							from:	firstIndex.
					].

			firstIndex := firstIndex + ( part indices size // 4 ).
			materials.
		].
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> edgeScales [
	"empty when no part has them; a part without them counts as one"
	(
		self sourceModel parts
			allSatisfy:
			[ :each |
				each edgeScales isEmpty.
			]
	)
		ifTrue:
		[
			^ ByteArray new.
		].

	^ ByteArray
		streamContents:
		[ :stream |
			self sourceModel parts
				do:
				[ :each |
					stream
						nextPutAll:
						(
							self
								edgeScalesOf:	each
						).
				].
		].
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> edgeScalesOf: aSourcePartSceneRudesheim [
	aSourcePartSceneRudesheim edgeScales isEmpty
		ifFalse:
		[
			^ aSourcePartSceneRudesheim edgeScales.
		].

	^ Rudesheim Scene Bytes
		bytesOfFloats:
		(
			Array
				new:	aSourcePartSceneRudesheim vertexCount
				withAll:	1
		).
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> sphericalDeform [
	|
		indices
		parameters
		bytesClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.

	indices :=
		self
			flatCollectParts:
			[ :part :firstVertex |
				|
					deform
				|

				deform := part sphericalDeform.

				(
					bytesClass
						unsignedLongsOf:	deform vertexIndices
				)
					collect:
					[ :each |
						each + firstVertex.
					].
			].

	parameters :=
		self sourceModel parts asArray
			flatCollect:
			[ :part |
				|
					deform
					transform
				|

				deform := part sphericalDeform.

				transform :=
					self
						transformOf:	part.

				(
					bytesClass
						vectorsOf:	deform parameters
						size:	3
				)
					flatCollect:
					[ :each |
						transform
							transformPoint:	each.
					].
			].

	^ sceneNamespace SphericalDeform
		vertexIndices:
		(
			bytesClass
				bytesOfIntegers:	indices
		)
		parameters:
		(
			bytesClass
				bytesOfFloats:	parameters
		).
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> normalDeltasOf: aMorphSceneRudesheim
at: anIndexInteger
by: anAffineSceneRudesheim [
	"turned like the normals. A uniform scale is taken out: a difference of unit normals has no unit."
	|
		moved
	|

	aMorphSceneRudesheim normalDeltas isEmpty
		ifTrue:
		[
			^ #( 0 0 0 ).
		].

	moved :=
		anAffineSceneRudesheim
			transformVector:
			(
				Rudesheim Scene Bytes
					floats:	aMorphSceneRudesheim normalDeltas
					at:	anIndexInteger
					size:	3
			).

	^ moved /
	(
		anAffineSceneRudesheim determinant abs
			raisedTo:	1 / 3
	).
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> morphs [
	|
		occurrences
	|

	occurrences :=
		self
			flatCollectParts:
			[ :part :firstVertex |
				|
					transform
				|

				transform :=
					self
						transformOf:	part.

				part morphs asArray
					collect:
					[ :each |
						{
							each.
							transform.
							firstVertex
						}.
					].
			].

	^
	(
		(
			occurrences
				groupedBy:
				[ :each |
					each first name.
				]
		) associations
			collect:
			[ :each |
				each key ->
				(
					self
						morphNamed:	each key
						from:	each value
				).
			]
	) asDictionary.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> flatCollectParts: aBlockClosure [
	"like flatCollect:, the block also getting the number of vertices in the parts before"
	|
		firstVertex
	|

	firstVertex := 0.

	^ self sourceModel parts asArray
		flatCollect:
		[ :part |
			|
				collected
			|

			collected :=
				aBlockClosure
					value:	part
					value:	firstVertex.

			firstVertex := firstVertex + part vertexCount.
			collected.
		].
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> morphNamed: aNameString
from: anOccurrenceArray [
	"one morph of the model from the same-named morphs of its parts, each given as {morph. transform. first vertex}"
	|
		indices
		deltas
		normalDeltas
		morph
		bytesClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.

	indices :=
		anOccurrenceArray
			flatCollect:
			[ :each |
				|
					firstVertex
				|

				firstVertex := each third.

				(
					bytesClass
						unsignedLongsOf:	each first vertexIndices
				)
					collect:
					[ :vertex |
						vertex + firstVertex.
					].
			].

	deltas :=
		anOccurrenceArray
			flatCollect:
			[ :each |
				|
					transform
				|

				transform := each second.

				(
					bytesClass
						vectorsOf:	each first deltas
						size:	3
				)
					flatCollect:
					[ :delta |
						transform
							transformVector:	delta.
					].
			].

	morph :=
		sceneNamespace Morph
			name:	aNameString
			vertexIndices:
			(
				bytesClass
					bytesOfIntegers:	indices
			)
			deltas:
			(
				bytesClass
					bytesOfFloats:	deltas
			).

	(
		anOccurrenceArray
			allSatisfy:
			[ :each |
				each first normalDeltas isEmpty.
			]
	)
		ifTrue:
		[
			^ morph.
		].

	normalDeltas :=
		anOccurrenceArray
			flatCollect:
			[ :each |
				(
					0
						to:	each first vertexIndices size // 4 - 1
				)
					flatCollect:
					[ :index |
						self
							normalDeltasOf:	each first
							at:	index
							by:	each second.
					].
			].

	morph
		normalDeltas:
		(
			bytesClass
				bytesOfFloats:	normalDeltas
		).

	^ morph.
]

{ #category : 'initialization' }
GeometryConverterSceneRudesheim >> setSourceModel: aSourceModelSceneRudesheim [
	sourceModel := aSourceModelSceneRudesheim.
]

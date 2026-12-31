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
	^ self error: 'sourceModel is not set'.
]

{ #category : 'accessing' }
GeometryConverterSceneRudesheim >> sourceModel [
	^ sourceModel ifNil: [ sourceModel := self defaultSourceModel ].
]

{ #category : 'accessing' }
GeometryConverterSceneRudesheim >> sourceModel: aSourceModelSceneRudesheim [
	sourceModel := aSourceModelSceneRudesheim.
]

{ #category : 'defaults' }
GeometryConverterSceneRudesheim >> defaultUsedBones [
	^ self collectUsedBones.
]

{ #category : 'accessing' }
GeometryConverterSceneRudesheim >> usedBones [
	^ usedBones ifNil: [ usedBones := self defaultUsedBones ].
]

{ #category : 'defaults' }
GeometryConverterSceneRudesheim >> defaultSlotsByBone [
	^ self collectSlots.
]

{ #category : 'accessing' }
GeometryConverterSceneRudesheim >> slotsByBone [
	^ slotsByBone ifNil: [ slotsByBone := self defaultSlotsByBone ].
]

{ #category : 'instance creation' }
GeometryConverterSceneRudesheim class >> on: aSourceModelSceneRudesheim [
	^ self new
		sourceModel: aSourceModelSceneRudesheim;
		yourself.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> collectUsedBones [
	|
		used
	|

	used := Set new.
	self sourceModel parts do:
	[ :part |
		0 to: part jointWeights size // 4 - 1 do:
		[ :index |
			0 < (part jointWeights float32AtOffset: index * 4)
				ifTrue: [ used add: (part jointIndices unsignedShortAt: index * 2 + 1) ].
		].
	].

	^ used asArray sorted.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> collectSlots [
	|
		slots
	|

	slots := Dictionary new.
	self usedBones doWithIndex: [ :each :index | slots at: each put: index - 1 ].

	^ slots.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> transformOf: aSourcePartSceneRudesheim [
	^ self sourceModel convention conversion composedWith: aSourcePartSceneRudesheim placement.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> attributeOf: anAttributeSceneRudesheim [
	^ ByteArray streamContents:
	[ :stream |
		self sourceModel parts do: [ :each | stream nextPutAll: (anAttributeSceneRudesheim SourcePart read: each) ].
	].
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> vectorsOf: anAttributeSceneRudesheim with: aTransformBlockClosure [
	^ ByteArray streamContents:
	[ :stream |
		self sourceModel parts do:
		[ :part |
			|
				bytes
				transform
			|

			bytes := (anAttributeSceneRudesheim SourcePart read: part) copy.
			transform := self transformOf: part.
			0 to: bytes size // 12 - 1 do:
			[ :index |
				BytesSceneRudesheim
					floats:	bytes
					at:	index
					put:	(aTransformBlockClosure value: transform value: (BytesSceneRudesheim floats: bytes at: index size: 3)).
			].
			stream nextPutAll: bytes.
		].
	].
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> jointIndices [
	|
		bytes
		weights
	|

	bytes := self attributeOf: Rudesheim Scene Attribute JointIndex.
	weights := self attributeOf: Rudesheim Scene Attribute JointWeight.
	0 to: bytes size // 2 - 1 do:
	[ :index |
		|
			slot
		|

		slot := 0.
		0 < (weights float32AtOffset: index * 4)
			ifTrue: [ slot := self slotsByBone at: (bytes unsignedShortAt: index * 2 + 1) ].
		bytes unsignedShortAt: index * 2 + 1 put: slot.
	].

	^ bytes.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> vertices [
	|
		vertices
	|

	vertices := VerticesSceneRudesheim new
		count: (self sourceModel parts inject: 0 into: [ :sum :each | sum + each vertexCount ]);
		yourself.
	Rudesheim Scene Attribute all do:
	[ :each |
		each Vertices write: (each SourcePart convertedBy: self) to: vertices.
	].

	^ vertices.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> indicesOf: aSourcePartSceneRudesheim from: aFirstVertexInteger [
	|
		bytes
		isFlipped
	|

	isFlipped := (self transformOf: aSourcePartSceneRudesheim) determinant < 0.
	self sourceModel convention isFrontClockwise ifTrue: [ isFlipped := isFlipped not ].
	bytes := aSourcePartSceneRudesheim indices copy.
	0 to: bytes size // 4 - 1 do:
	[ :index |
		bytes
			unsignedLongAt:	index * 4 + 1
			put:	(bytes unsignedLongAt: index * 4 + 1) + aFirstVertexInteger.
	].
	isFlipped ifFalse: [ ^ bytes ].
	0 to: bytes size // 12 - 1 do:
	[ :index |
		|
			second
		|

		second := bytes unsignedLongAt: index * 12 + 5.
		bytes unsignedLongAt: index * 12 + 5 put: (bytes unsignedLongAt: index * 12 + 9).
		bytes unsignedLongAt: index * 12 + 9 put: second.
	].

	^ bytes.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> indices [
	|
		firstVertex
	|

	firstVertex := 0.

	^ ByteArray streamContents:
	[ :stream |
		self sourceModel parts do:
		[ :part |
			stream nextPutAll: (self indicesOf: part from: firstVertex).
			firstVertex := firstVertex + part vertexCount.
		].
	].
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> texturesOf: anArray [
	^ self class texturesOf: anArray.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim class >> texturesOf: anArray [
	^ anArray collect: [ :each | each asTextureSceneRudesheim ].
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> materialOf: aSourceMaterialSceneRudesheim from: aFirstIndexInteger [
	|
		convention
	|

	convention := self sourceModel convention.

	^ aSourceMaterialSceneRudesheim copy
		indexStart: aSourceMaterialSceneRudesheim indexStart + aFirstIndexInteger;
		diffuse: (convention color: aSourceMaterialSceneRudesheim diffuse);
		edgeColor: (convention color: aSourceMaterialSceneRudesheim edgeColor);
		edgeWidth: aSourceMaterialSceneRudesheim edgeWidth * convention unit;
		baseTextures: (self texturesOf: aSourceMaterialSceneRudesheim baseTextures);
		sphereTextures: (self texturesOf: aSourceMaterialSceneRudesheim sphereTextures);
		toonTextures: (self texturesOf: aSourceMaterialSceneRudesheim toonTextures);
		yourself.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> materials [
	|
		firstIndex
		materials
	|

	firstIndex := 0.
	materials := OrderedCollection new.
	self sourceModel parts do:
	[ :part |
		part materials do: [ :each | materials add: (self materialOf: each from: firstIndex) ].
		firstIndex := firstIndex + (part indices size // 4).
	].

	^ materials asArray.
]

{ #category : 'converting' }
GeometryConverterSceneRudesheim >> morphs [
	|
		collected
		firstVertex
		morphs
	|

	collected := OrderedDictionary new.
	firstVertex := 0.
	self sourceModel parts do:
	[ :part |
		|
			transform
		|

		transform := self transformOf: part.
		part morphs do:
		[ :morph |
			|
				lists
			|

			lists := collected at: morph name ifAbsentPut: [ { OrderedCollection new. OrderedCollection new } ].
			0 to: morph vertexIndices size // 4 - 1 do:
			[ :index |
				lists first add: (morph vertexIndices unsignedLongAt: index * 4 + 1) + firstVertex.
				lists second addAll: (transform transformVector: (BytesSceneRudesheim floats: morph deltas at: index size: 3)).
			].
		].
		firstVertex := firstVertex + part vertexCount.
	].
	morphs := Dictionary new.
	collected keysAndValuesDo:
	[ :name :lists |
		morphs
			at:	name
			put:
			(
				MorphSceneRudesheim new
					name: name;
					vertexIndices: (BytesSceneRudesheim bytesOfIntegers: lists first);
					deltas: (BytesSceneRudesheim bytesOfFloats: lists second);
					yourself
			).
	].

	^ morphs.
]

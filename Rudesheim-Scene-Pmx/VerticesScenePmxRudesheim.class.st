"
The vertices of a PMX file as one ByteArray per attribute. The spherical deform (C, R0, R1) is kept beside them.
"
Class {
	#name : 'VerticesScenePmxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'positions',
		'normals',
		'textureCoordinates',
		'jointIndices',
		'jointWeights',
		'edgeScales',
		'sphericalIndices',
		'sphericalParameters',
		'deformTypes'
	],
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'instance creation' }
VerticesScenePmxRudesheim class >> count: aCountInteger [
	^ self new
		setCount:	aCountInteger;
		yourself.
]

{ #category : 'initialization' }
VerticesScenePmxRudesheim >> setCount: aCountInteger [
	positions :=
		ByteArray
			new:	aCountInteger * 12.

	normals :=
		ByteArray
			new:	aCountInteger * 12.

	textureCoordinates :=
		ByteArray
			new:	aCountInteger * 8.

	jointIndices :=
		ByteArray
			new:	aCountInteger * 8.

	jointWeights :=
		ByteArray
			new:	aCountInteger * 16.

	edgeScales :=
		ByteArray
			new:	aCountInteger * 4.
]

{ #category : 'defaults' }
VerticesScenePmxRudesheim >> defaultPositions [
	^ ByteArray new.
]

{ #category : 'accessing' }
VerticesScenePmxRudesheim >> positions [
	^ positions
		ifNil:
		[
			positions := self defaultPositions.
		].
]

{ #category : 'defaults' }
VerticesScenePmxRudesheim >> defaultNormals [
	^ ByteArray new.
]

{ #category : 'accessing' }
VerticesScenePmxRudesheim >> normals [
	^ normals
		ifNil:
		[
			normals := self defaultNormals.
		].
]

{ #category : 'defaults' }
VerticesScenePmxRudesheim >> defaultTextureCoordinates [
	^ ByteArray new.
]

{ #category : 'accessing' }
VerticesScenePmxRudesheim >> textureCoordinates [
	^ textureCoordinates
		ifNil:
		[
			textureCoordinates := self defaultTextureCoordinates.
		].
]

{ #category : 'defaults' }
VerticesScenePmxRudesheim >> defaultJointIndices [
	^ ByteArray new.
]

{ #category : 'accessing' }
VerticesScenePmxRudesheim >> jointIndices [
	^ jointIndices
		ifNil:
		[
			jointIndices := self defaultJointIndices.
		].
]

{ #category : 'defaults' }
VerticesScenePmxRudesheim >> defaultJointWeights [
	^ ByteArray new.
]

{ #category : 'accessing' }
VerticesScenePmxRudesheim >> jointWeights [
	^ jointWeights
		ifNil:
		[
			jointWeights := self defaultJointWeights.
		].
]

{ #category : 'defaults' }
VerticesScenePmxRudesheim >> defaultEdgeScales [
	^ ByteArray new.
]

{ #category : 'accessing' }
VerticesScenePmxRudesheim >> edgeScales [
	^ edgeScales
		ifNil:
		[
			edgeScales := self defaultEdgeScales.
		].
]

{ #category : 'defaults' }
VerticesScenePmxRudesheim >> defaultSphericalIndices [
	^ OrderedCollection new.
]

{ #category : 'accessing' }
VerticesScenePmxRudesheim >> sphericalIndices [
	^ sphericalIndices
		ifNil:
		[
			sphericalIndices := self defaultSphericalIndices.
		].
]

{ #category : 'defaults' }
VerticesScenePmxRudesheim >> defaultSphericalParameters [
	^ OrderedCollection new.
]

{ #category : 'accessing' }
VerticesScenePmxRudesheim >> sphericalParameters [
	^ sphericalParameters
		ifNil:
		[
			sphericalParameters := self defaultSphericalParameters.
		].
]

{ #category : 'defaults' }
VerticesScenePmxRudesheim >> defaultDeformTypes [
	^
	{
		Rudesheim Scene PMX SingleDeform.
		Rudesheim Scene PMX PairDeform.
		Rudesheim Scene PMX QuadDeform.
		Rudesheim Scene PMX SphericalDeform.
		Rudesheim Scene PMX QuadDeform
	}.
]

{ #category : 'accessing' }
VerticesScenePmxRudesheim >> deformTypes [
	^ deformTypes
		ifNil:
		[
			deformTypes := self defaultDeformTypes.
		].
]

{ #category : 'reading' }
VerticesScenePmxRudesheim >> copy: aSizeInteger
from: aDocumentScenePmxRudesheim
into: aTargetByteArray
at: anIndexInteger [
	"the next record of a column, as it is in the file"
	aTargetByteArray
		replaceFrom:	anIndexInteger * aSizeInteger + 1
		to:	( anIndexInteger + 1 ) * aSizeInteger
		with:
		(
			aDocumentScenePmxRudesheim
				next:	aSizeInteger
		)
		startingAt:	1.
]

{ #category : 'reading' }
VerticesScenePmxRudesheim >> readFrom: aDocumentScenePmxRudesheim
at: anIndexInteger [
	self
		copy:	12
		from:	aDocumentScenePmxRudesheim
		into:	self positions
		at:	anIndexInteger.

	self
		copy:	12
		from:	aDocumentScenePmxRudesheim
		into:	self normals
		at:	anIndexInteger.

	self
		copy:	8
		from:	aDocumentScenePmxRudesheim
		into:	self textureCoordinates
		at:	anIndexInteger.

	aDocumentScenePmxRudesheim
		skip:	16 * aDocumentScenePmxRudesheim additionalCoordinateCount.

	(
		self deformTypes
			at:
			(
				aDocumentScenePmxRudesheim
					nextUnsigned:	1
			) + 1
	)
		readFrom:	aDocumentScenePmxRudesheim
		into:	self
		at:	anIndexInteger.

	self
		copy:	4
		from:	aDocumentScenePmxRudesheim
		into:	self edgeScales
		at:	anIndexInteger.
]

{ #category : 'building' }
VerticesScenePmxRudesheim >> bones: aBoneArray
weights: aWeightArray
at: anIndexInteger [
	"up to four of each; the rest stay zero, as does a bone numbered -1"
	aBoneArray
		doWithIndex:
		[ :each :index |
			self jointIndices
				unsignedShortAt:	( anIndexInteger * 4 + index - 1 ) * 2 + 1
				put:
				(
					each
						max:	0
				).
		].

	aWeightArray
		doWithIndex:
		[ :each :index |
			self jointWeights
				float32AtOffset:	( anIndexInteger * 4 + index - 1 ) * 4
				put:	each asFloat.
		].
]

{ #category : 'building' }
VerticesScenePmxRudesheim >> addSphericalVertex: anIndexInteger
parameters: aParameterArray [
	self sphericalIndices
		add:	anIndexInteger.

	self sphericalParameters
		addAll:	aParameterArray.
]

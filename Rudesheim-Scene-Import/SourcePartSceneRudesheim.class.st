"
Geometry in source coordinates. placement moves it into the space of the whole source model. jointIndices are uint16 x 4 source bone numbers. Material ranges and morph indices count from this part.
"
Class {
	#name : 'SourcePartSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'placement',
		'positions',
		'normals',
		'textureCoordinates',
		'jointIndices',
		'jointWeights',
		'indices',
		'materials',
		'morphs',
		'edgeScales',
		'sphericalDeform'
	],
	#category : 'Rudesheim-Scene-Import-Source',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Source'
}

{ #category : 'defaults' }
SourcePartSceneRudesheim >> defaultPlacement [
	^ Rudesheim Scene Affine identity.
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> placement [
	^ placement
		ifNil:
		[
			placement := self defaultPlacement.
		].
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> placement: anAffineSceneRudesheim [
	placement := anAffineSceneRudesheim.
]

{ #category : 'defaults' }
SourcePartSceneRudesheim >> defaultPositions [
	^ ByteArray new.
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> positions [
	^ positions
		ifNil:
		[
			positions := self defaultPositions.
		].
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> positions: aByteArray [
	positions := aByteArray.
]

{ #category : 'defaults' }
SourcePartSceneRudesheim >> defaultNormals [
	^ ByteArray new.
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> normals [
	^ normals
		ifNil:
		[
			normals := self defaultNormals.
		].
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> normals: aByteArray [
	normals := aByteArray.
]

{ #category : 'defaults' }
SourcePartSceneRudesheim >> defaultTextureCoordinates [
	^ ByteArray new.
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> textureCoordinates [
	^ textureCoordinates
		ifNil:
		[
			textureCoordinates := self defaultTextureCoordinates.
		].
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> textureCoordinates: aByteArray [
	textureCoordinates := aByteArray.
]

{ #category : 'defaults' }
SourcePartSceneRudesheim >> defaultJointIndices [
	^ ByteArray new.
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> jointIndices [
	^ jointIndices
		ifNil:
		[
			jointIndices := self defaultJointIndices.
		].
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> jointIndices: aByteArray [
	jointIndices := aByteArray.
]

{ #category : 'defaults' }
SourcePartSceneRudesheim >> defaultJointWeights [
	^ ByteArray new.
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> jointWeights [
	^ jointWeights
		ifNil:
		[
			jointWeights := self defaultJointWeights.
		].
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> jointWeights: aByteArray [
	jointWeights := aByteArray.
]

{ #category : 'defaults' }
SourcePartSceneRudesheim >> defaultIndices [
	^ ByteArray new.
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> indices [
	^ indices
		ifNil:
		[
			indices := self defaultIndices.
		].
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> indices: aByteArray [
	indices := aByteArray.
]

{ #category : 'defaults' }
SourcePartSceneRudesheim >> defaultMaterials [
	^ #(  ).
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> materials [
	^ materials
		ifNil:
		[
			materials := self defaultMaterials.
		].
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> materials: anArray [
	materials := anArray.
]

{ #category : 'defaults' }
SourcePartSceneRudesheim >> defaultMorphs [
	^ #(  ).
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> morphs [
	^ morphs
		ifNil:
		[
			morphs := self defaultMorphs.
		].
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> morphs: anArray [
	morphs := anArray.
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> vertexCount [
	^ self positions size // 12.
]

{ #category : 'defaults' }
SourcePartSceneRudesheim >> defaultEdgeScales [
	^ ByteArray new.
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> edgeScales [
	^ edgeScales
		ifNil:
		[
			edgeScales := self defaultEdgeScales.
		].
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> edgeScales: aByteArray [
	edgeScales := aByteArray.
]

{ #category : 'defaults' }
SourcePartSceneRudesheim >> defaultSphericalDeform [
	^ Rudesheim Scene SphericalDeform new.
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> sphericalDeform [
	^ sphericalDeform
		ifNil:
		[
			sphericalDeform := self defaultSphericalDeform.
		].
]

{ #category : 'accessing' }
SourcePartSceneRudesheim >> sphericalDeform: aSphericalDeformSceneRudesheim [
	sphericalDeform := aSphericalDeformSceneRudesheim.
]

{ #category : 'converting' }
SourcePartSceneRudesheim >> bindToBone: aBoneInteger [
	"every vertex follows this one bone"
	|
		count
		indices
		weights
	|

	count := self vertexCount.

	indices :=
		ByteArray
			new:	count * 8.

	weights :=
		ByteArray
			new:	count * 16.

	0
		to:	count - 1
		do:
		[ :each |
			indices
				unsignedShortAt:	each * 8 + 1
				put:	aBoneInteger.

			weights
				float32AtOffset:	each * 16
				put:	1.
		].

	self
		jointIndices:	indices;
		jointWeights:	weights.
]

{ #category : 'converting' }
SourcePartSceneRudesheim >> writeAttributes: aCollection
reading: aBlockClosure [
	"aBlockClosure answers the bytes of an attribute, each format in its own way"
	aCollection
		do:
		[ :each |
			each SourcePart
				write:
				(
					aBlockClosure
						value:	each
				)
				to:	self.
		].
]

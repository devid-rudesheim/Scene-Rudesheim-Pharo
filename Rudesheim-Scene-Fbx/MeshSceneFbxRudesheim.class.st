"
The polygons of one FBX Geometry record. A corner is an Array of the numbers (from 0) of its geometric attributes, in their order.
"
Class {
	#name : 'MeshSceneFbxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'node',
		'positions',
		'normals',
		'textureCoordinates'
	],
	#category : 'Rudesheim-Scene-Fbx-Mesh',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Mesh'
}

{ #category : 'instance creation' }
MeshSceneFbxRudesheim class >> on: aNodeSceneFbxRudesheim [
	^ self new
		setNode:	aNodeSceneFbxRudesheim;
		yourself.
]

{ #category : 'initialization' }
MeshSceneFbxRudesheim >> setNode: aNodeSceneFbxRudesheim [
	node := aNodeSceneFbxRudesheim.
]

{ #category : 'defaults' }
MeshSceneFbxRudesheim >> defaultNode [
	^ self
		error:	'node is not set'.
]

{ #category : 'accessing' }
MeshSceneFbxRudesheim >> node [
	^ node
		ifNil:
		[
			node := self defaultNode.
		].
]

{ #category : 'defaults' }
MeshSceneFbxRudesheim >> defaultPositions [
	^ self node
		valueOf:	'Vertices'.
]

{ #category : 'accessing' }
MeshSceneFbxRudesheim >> positions [
	^ positions
		ifNil:
		[
			positions := self defaultPositions.
		].
]

{ #category : 'defaults' }
MeshSceneFbxRudesheim >> defaultNormals [
	^
	(
		self node
			childNamed:	'LayerElementNormal'
	)
		valueOf:	'Normals'.
]

{ #category : 'accessing' }
MeshSceneFbxRudesheim >> normals [
	^ normals
		ifNil:
		[
			normals := self defaultNormals.
		].
]

{ #category : 'defaults' }
MeshSceneFbxRudesheim >> defaultTextureCoordinates [
	^
	(
		self node
			childNamed:	'LayerElementUV'
	)
		valueOf:	'UV'.
]

{ #category : 'accessing' }
MeshSceneFbxRudesheim >> textureCoordinates [
	^ textureCoordinates
		ifNil:
		[
			textureCoordinates := self defaultTextureCoordinates.
		].
]

{ #category : 'accessing' }
MeshSceneFbxRudesheim >> vertexIndices [
	"the position number of each corner; a negative one ends a polygon"
	^ self node
		valueOf:	'PolygonVertexIndex'.
]

{ #category : 'converting' }
MeshSceneFbxRudesheim >> corners [
	"every corner of every polygon, in file order: the number of each geometric attribute"
	|
		columns
	|

	columns :=
		Rudesheim Scene Attribute geometric
			collect:
			[ :each |
				each Fbx
					numbersIn:	self.
			].

	^
	(
		1
			to:	self vertexIndices size
	) asArray
		collect:
		[ :index |
			columns
				collect:
				[ :each |
					each
						at:	index.
				].
		].
]

{ #category : 'converting' }
MeshSceneFbxRudesheim >> polygons [
	|
		vertexIndices
		corners
		ends
	|

	vertexIndices := self vertexIndices.
	corners := self corners.

	"a negative number closes a polygon"
	ends :=
	(
		1
			to:	vertexIndices size
	)
		select:
		[ :each |
			(
				vertexIndices
					at:	each
			) < 0.
		].

	^ ends
		withIndexCollect:
		[ :end :index |
			corners
				copyFrom:
				(
					ends
						at:	index - 1
						ifAbsent:
						[
							0.
						]
				) + 1
				to:	end.
		].
]

{ #category : 'converting' }
MeshSceneFbxRudesheim >> materialNumbersOf: anInteger [
	"the material (from 0) of each of the anInteger polygons"
	|
		element
	|

	element :=
		self node
			childNamed:	'LayerElementMaterial'.

	^
	(
		element
			valueOf:	Rudesheim Scene Mapping Fbx recordName
	) Fbx
		polygonNumbers:
		(
			element
				valueOf:	'Materials'
		)
		count:	anInteger.
]

{ #category : 'converting' }
MeshSceneFbxRudesheim >> trianglesByMaterial [
	"material number -> corners, three a triangle"
	|
		polygons
		materialNumbers
		triangles
		polygonClass
		positionClass
	|

	polygonClass := Rudesheim Scene Polygon.
	positionClass := Rudesheim Scene Attribute Position Fbx.
	polygons := self polygons.

	materialNumbers :=
		self
			materialNumbersOf:	polygons size.

	triangles := OrderedDictionary new.

	polygons
		doWithIndex:
		[ :each :index |
			|
				polygon
				corners
			|

			polygon :=
				polygonClass
					onPoints:
					(
						each
							collect:
							[ :corner |
								positionClass
									valueAt:	corner first
									in:	self.
							]
					).

			corners := polygon triangles.

			corners isEmpty
				ifFalse:
				[
					(
						triangles
							at:
							(
								materialNumbers
									at:	index
							)
							ifAbsentPut:
							[
								OrderedCollection new.
							]
					)
						addAll:
						(
							corners
								collect:
								[ :corner |
									each
										at:	corner.
								]
						).
				].
		].

	^ triangles.
]

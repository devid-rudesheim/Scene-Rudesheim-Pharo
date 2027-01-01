"
Signals an Error for a converted model that would draw wrongly.
"
Class {
	#name : 'ValidatorSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Import-Convert',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Convert'
}

{ #category : 'accessing' }
ValidatorSceneRudesheim class >> jointLimit [
	^ 188.
]

{ #category : 'testing' }
ValidatorSceneRudesheim class >> checkIndices: aGraphicsModelSceneRudesheim [
	|
		indices
		count
		covered
		corners
	|

	indices := aGraphicsModelSceneRudesheim indices.
	count := aGraphicsModelSceneRudesheim vertices count.

	0 = ( indices size \\ 12 )
		ifFalse:
		[
			self
				error:	'indices are not triangles'.
		].

	corners :=
		Rudesheim Scene Bytes
			unsignedLongsOf:	indices.

	(
		corners
			allSatisfy:
			[ :each |
				each < count.
			]
	)
		ifFalse:
		[
			self
				error:	'index out of the vertices'.
		].

	covered :=
		aGraphicsModelSceneRudesheim materials
			inject:	0
			into:
			[ :sum :each |
				sum + each indexCount.
			].

	corners size = covered
		ifFalse:
		[
			self
				error:	'materials do not cover the indices'.
		].
]

{ #category : 'testing' }
ValidatorSceneRudesheim class >> checkJoints: aGraphicsModelSceneRudesheim [
	|
		vertices
		jointCount
	|

	vertices := aGraphicsModelSceneRudesheim vertices.
	jointCount := aGraphicsModelSceneRudesheim skeleton jointCount.

	self jointLimit < jointCount
		ifTrue:
		[
			self
				error:	'too many joints for the shader: ' , jointCount printString.
		].

	vertices jointWeights size = ( vertices count * 16 )
		ifFalse:
		[
			self
				error:	'not every vertex has weights'.
		].

	vertices jointIndices size = ( vertices count * 8 )
		ifFalse:
		[
			self
				error:	'not every vertex has joints'.
		].

	0
		to:	vertices count - 1
		do:
		[ :vertex |
			|
				slots
				total
			|

			slots :=
			(
				0
					to:	3
			)
				collect:
				[ :each |
					vertex * 4 + each.
				].

			(
				slots
					allSatisfy:
					[ :each |
						(
							vertices jointIndices
								unsignedShortAt:	each * 2 + 1
						) < jointCount.
					]
			)
				ifFalse:
				[
					self
						error:	'joint out of the palette'.
				].

			total :=
			(
				slots
					collect:
					[ :each |
						vertices jointWeights
							float32AtOffset:	each * 4.
					]
			) sum.

			0.01 < ( total - 1 ) abs
				ifTrue:
				[
					self
						error:	'weights do not sum to one: ' , total printString.
				].
		].
]

{ #category : 'testing' }
ValidatorSceneRudesheim class >> reversedFaceRatio: aGraphicsModelSceneRudesheim [
	|
		indices
		vertices
		reversed
		faces
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.
	indices := aGraphicsModelSceneRudesheim indices.
	vertices := aGraphicsModelSceneRudesheim vertices.
	faces := indices size // 12.

	reversed :=
	(
		0
			to:	faces - 1
	)
		count:
		[ :face |
			|
				corners
				points
				first
				second
				cross
				normal
			|

			corners :=
				#( 0 4 8 )
					collect:
					[ :each |
						indices
							unsignedLongAt:	face * 12 + each + 1.
					].

			points :=
				corners
					collect:
					[ :each |
						bytesClass
							floats:	vertices positions
							at:	each
							size:	3.
					].

			first := points second - points first.
			second := points third - points first.

			cross :=
				first
					crossRudesheim:	second.

			normal :=
				corners
					inject:	#( 0 0 0 )
					into:
					[ :sum :each |
						sum +
						(
							bytesClass
								floats:	vertices normals
								at:	each
								size:	3
						).
					].

			( cross * normal ) sum < 0.
		].

	^ reversed /
	(
		faces
			max:	1
	).
]

{ #category : 'testing' }
ValidatorSceneRudesheim class >> validate: aGraphicsModelSceneRudesheim [
	self
		checkIndices:	aGraphicsModelSceneRudesheim.

	self
		checkJoints:	aGraphicsModelSceneRudesheim.

	0.5 <
	(
		self
			reversedFaceRatio:	aGraphicsModelSceneRudesheim
	)
		ifTrue:
		[
			self
				error:	'most faces look away from their normals: ' , aGraphicsModelSceneRudesheim name.
		].
]

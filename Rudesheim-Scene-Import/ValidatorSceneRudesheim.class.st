"
Signals an Error for a converted model that would draw wrongly.
"
Class {
	#name : 'ValidatorSceneRudesheim',
	#superclass : 'Object',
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
			Error
				signal:	'indices are not triangles'.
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
			Error
				signal:	'index out of the vertices'.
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
			Error
				signal:	'materials do not cover the indices'.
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
			Error
				signal:	'too many joints for the shader: ' , jointCount printString.
		].

	vertices jointWeights size = ( vertices count * 16 )
		ifFalse:
		[
			Error
				signal:	'not every vertex has weights'.
		].

	vertices jointIndices size = ( vertices count * 8 )
		ifFalse:
		[
			Error
				signal:	'not every vertex has joints'.
		].

	0
		to:	vertices count - 1
		do:
		[ :vertex |
			|
				total
			|

			total := 0.

			0
				to:	3
				do:
				[ :each |
					|
						slot
					|

					slot := vertex * 4 + each.

					(
						vertices jointIndices
							unsignedShortAt:	slot * 2 + 1
					) < jointCount
						ifFalse:
						[
							Error
								signal:	'joint out of the palette'.
						].

					total :=
						total +
						(
							vertices jointWeights
								float32AtOffset:	slot * 4
						).
				].

			0.01 < ( total - 1 ) abs
				ifTrue:
				[
					Error
						signal:	'weights do not sum to one: ' , total printString.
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
	reversed := 0.
	faces := indices size // 12.

	0
		to:	faces - 1
		do:
		[ :face |
			|
				corners
				points
				first
				second
				normal
				cross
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

			( cross * normal ) sum < 0
				ifTrue:
				[
					reversed := reversed + 1.
				].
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
			Error
				signal:	'most faces look away from their normals: ' , aGraphicsModelSceneRudesheim name.
		].
]

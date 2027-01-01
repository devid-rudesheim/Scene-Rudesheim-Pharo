"
A flat polygon that may be concave, cut into triangles ear by ear. points are the corners seen along the axis the polygon faces most.
"
Class {
	#name : 'PolygonSceneFbxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'points',
		'remaining',
		'orientation'
	],
	#category : 'Rudesheim-Scene-Fbx-Mesh',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Mesh'
}

{ #category : 'instance creation' }
PolygonSceneFbxRudesheim class >> onPoints: anArray [
	"anArray holds x y z of each corner"
	^ self new
		setPoints:
		(
			self
				flatten:	anArray
		);
		yourself.
]

{ #category : 'converting' }
PolygonSceneFbxRudesheim class >> flatten: anArray [
	"drops the axis the polygon's normal points along most"
	|
		normal
		axis
	|

	normal :=
	(
		1
			to:	anArray size
	)
		inject:	#( 0 0 0 )
		into:
		[ :sum :each |
			|
				from
				to
			|

			from :=
				anArray
					at:	each.

			to :=
				anArray
					at:	each \\ anArray size + 1.

			sum +
			{
				( ( from second - to second ) ) * ( from third + to third ).
				( ( from third - to third ) ) * ( from first + to first ).
				( ( from first - to first ) ) * ( from second + to second )
			}.
		].

	normal := normal abs.

	axis :=
		normal
			indexOf:	normal max.

	^ anArray
		collect:
		[ :each |
			(
				each
					at:	axis \\ 3 + 1
			) @
			(
				each
					at:	( axis + 1 ) \\ 3 + 1
			).
		].
]

{ #category : 'initialization' }
PolygonSceneFbxRudesheim >> setPoints: anArray [
	points := anArray.
]

{ #category : 'defaults' }
PolygonSceneFbxRudesheim >> defaultPoints [
	^ self
		error:	'points is not set'.
]

{ #category : 'accessing' }
PolygonSceneFbxRudesheim >> points [
	^ points
		ifNil:
		[
			points := self defaultPoints.
		].
]

{ #category : 'defaults' }
PolygonSceneFbxRudesheim >> defaultRemaining [
	^
	(
		1
			to:	self points size
	) asOrderedCollection.
]

{ #category : 'accessing' }
PolygonSceneFbxRudesheim >> remaining [
	^ remaining
		ifNil:
		[
			remaining := self defaultRemaining.
		].
]

{ #category : 'defaults' }
PolygonSceneFbxRudesheim >> defaultOrientation [
	^ self area sign.
]

{ #category : 'accessing' }
PolygonSceneFbxRudesheim >> orientation [
	^ orientation
		ifNil:
		[
			orientation := self defaultOrientation.
		].
]

{ #category : 'accessing' }
PolygonSceneFbxRudesheim >> area [
	"twice the signed area"
	|
		size
	|

	size := self points size.

	^
	(
		1
			to:	size
	)
		inject:	0
		into:
		[ :sum :each |
			sum +
			(
				(
					self points
						at:	each
				)
					crossProduct:
					(
						self points
							at:	each \\ size + 1
					)
			).
		].
]

{ #category : 'converting' }
PolygonSceneFbxRudesheim >> triangles [
	"the corner numbers, three a triangle; none when the polygon has no width"
	|
		triangles
		ear
	|

	self area abs <= 1e-6
		ifTrue:
		[
			^ #(  ).
		].

	triangles := OrderedCollection new.
	[
		self remaining size > 3.
	]
		whileTrue:
		[
			ear := self ear.

			triangles
				addAll:
				(
					self
						cornersAt:	ear
				).

			self remaining
				removeAt:	ear.
		].

	triangles
		addAll:	self remaining.

	^ triangles asArray.
]

{ #category : 'private' }
PolygonSceneFbxRudesheim >> ear [
	|
		places
	|

	places :=
		1
			to:	self remaining size.

	^ places
		detect:
		[ :each |
			self
				isEar:	each.
		]
		ifNone:
		[
			places
				detect:
				[ :each |
					(
						self
							turnAt:	each
					) abs <= 1e-10.
				]
				ifNone:
				[
					Error
						signal:	'a polygon without an ear'.
				].
		].
]

{ #category : 'private' }
PolygonSceneFbxRudesheim >> cornersAt: anInteger [
	^
	{
		self remaining
			atWrap:	anInteger - 1.
		self remaining
			at:	anInteger.
		self remaining
			atWrap:	anInteger + 1
	}.
]

{ #category : 'private' }
PolygonSceneFbxRudesheim >> turnAt: anInteger [
	|
		corners
	|

	corners :=
	(
		self
			cornersAt:	anInteger
	)
		collect:
		[ :each |
			self points
				at:	each.
		].

	^ corners second - corners first
		crossProduct:	corners third - corners first.
]

{ #category : 'testing' }
PolygonSceneFbxRudesheim >> isEar: anInteger [
	|
		corners
		triangle
	|

	(
		self
			turnAt:	anInteger
	) * self orientation > 1e-10
		ifFalse:
		[
			^ false.
		].

	corners :=
		self
			cornersAt:	anInteger.

	triangle :=
		corners
			collect:
			[ :each |
				self points
					at:	each.
			].

	^ self remaining
		noneSatisfy:
		[ :each |
			self
				triangle:	triangle
				holds:
				(
					self points
						at:	each
				).
		].
]

{ #category : 'testing' }
PolygonSceneFbxRudesheim >> triangle: anArray
holds: aPoint [
	"a point that sits on a corner does not count"
	(
		anArray
			anySatisfy:
			[ :each |
				(
					each
						distanceTo:	aPoint
				) < 1e-7.
			]
	)
		ifTrue:
		[
			^ false.
		].

	^
	(
		1
			to:	3
	)
		allSatisfy:
		[ :each |
			|
				from
				to
			|

			from :=
				anArray
					at:	each.

			to :=
				anArray
					at:	each \\ 3 + 1.

			(
				to - from
					crossProduct:	aPoint - from
			) * self orientation >= 0.
		].
]

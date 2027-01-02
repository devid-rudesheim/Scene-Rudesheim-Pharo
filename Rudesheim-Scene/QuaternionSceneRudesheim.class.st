"
A rotation as x y z w.
"
Class {
	#name : 'QuaternionSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'x',
		'y',
		'z',
		'w'
	],
	#category : 'Rudesheim-Scene-Math',
	#package : 'Rudesheim-Scene',
	#tag : 'Math'
}

{ #category : 'defaults' }
QuaternionSceneRudesheim >> defaultX [
	^ 0.
]

{ #category : 'accessing' }
QuaternionSceneRudesheim >> x [
	^ x
		ifNil:
		[
			x := self defaultX.
		].
]

{ #category : 'defaults' }
QuaternionSceneRudesheim >> defaultY [
	^ 0.
]

{ #category : 'accessing' }
QuaternionSceneRudesheim >> y [
	^ y
		ifNil:
		[
			y := self defaultY.
		].
]

{ #category : 'defaults' }
QuaternionSceneRudesheim >> defaultZ [
	^ 0.
]

{ #category : 'accessing' }
QuaternionSceneRudesheim >> z [
	^ z
		ifNil:
		[
			z := self defaultZ.
		].
]

{ #category : 'defaults' }
QuaternionSceneRudesheim >> defaultW [
	^ 1.
]

{ #category : 'accessing' }
QuaternionSceneRudesheim >> w [
	^ w
		ifNil:
		[
			w := self defaultW.
		].
]

{ #category : 'instance creation' }
QuaternionSceneRudesheim class >> x: anXNumber
y: aYNumber
z: aZNumber
w: aWNumber [
	^ self new
		setX:	anXNumber
		y:	aYNumber
		z:	aZNumber
		w:	aWNumber;
		yourself.
]

{ #category : 'instance creation' }
QuaternionSceneRudesheim class >> rotationOf: anAffineSceneRudesheim [
	|
		diagonal
		values
		largest
		difference
		sum
		plus
		minus
	|

	diagonal :=
		#( 1 2 3 )
			collect:
			[ :each |
				anAffineSceneRudesheim
					atRow:	each
					column:	each.
			].

	plus := 1 + diagonal first.
	minus := 1 - diagonal first.

	values :=
	{
		( plus - diagonal second - diagonal third ).
		( minus + diagonal second - diagonal third ).
		( minus - diagonal second + diagonal third ).
		( plus + diagonal second + diagonal third )
	}.

	largest :=
		values
			indexOf:	values max.

	difference :=
	[ :row :column |
		(
			anAffineSceneRudesheim
				atRow:	row
				column:	column
		) -
		(
			anAffineSceneRudesheim
				atRow:	column
				column:	row
		).
	].

	sum :=
	[ :row :column |
		(
			anAffineSceneRudesheim
				atRow:	row
				column:	column
		) +
		(
			anAffineSceneRudesheim
				atRow:	column
				column:	row
		).
	].

	^ self
		normalized:
		(
			{
				[
					{
						values first.
						sum
							value:	1
							value:	2.
						sum
							value:	1
							value:	3.
						difference
							value:	3
							value:	2
					}.
				].
				[
					{
						sum
							value:	1
							value:	2.
						values second.
						sum
							value:	2
							value:	3.
						difference
							value:	1
							value:	3
					}.
				].
				[
					{
						sum
							value:	1
							value:	3.
						sum
							value:	2
							value:	3.
						values third.
						difference
							value:	2
							value:	1
					}.
				].
				[
					{
						difference
							value:	3
							value:	2.
						difference
							value:	1
							value:	3.
						difference
							value:	2
							value:	1.
						values fourth
					}.
				]
			}
				at:	largest
		) value.
]

{ #category : 'instance creation' }
QuaternionSceneRudesheim class >> normalized: anArray [
	|
		unit
	|

	"a zero length has to fail here, so this does not use normalizedRudesheim"
	unit := anArray / anArray lengthRudesheim.

	^ self
		x:	unit first
		y:	unit second
		z:	unit third
		w:	unit fourth.
]

{ #category : 'converting' }
QuaternionSceneRudesheim >> asArray [
	^
	{
		self x.
		self y.
		self z.
		self w
	}.
]

{ #category : 'transforming' }
QuaternionSceneRudesheim >> * aQuaternionSceneRudesheim [
	|
		other
	|

	other := aQuaternionSceneRudesheim.

	^ self class
		x:	self w * other x + ( self x * other w ) + ( self y * other z ) - ( self z * other y )
		y:	self w * other y - ( self x * other z ) + ( self y * other w ) + ( self z * other x )
		z:	self w * other z + ( self x * other y ) - ( self y * other x ) + ( self z * other w )
		w:	self w * other w - ( self x * other x ) - ( self y * other y ) - ( self z * other z ).
]

{ #category : 'transforming' }
QuaternionSceneRudesheim >> changedBy: anAffineSceneRudesheim [
	|
		vector
	|

	vector :=
		anAffineSceneRudesheim
			transformVector:	self vector.

	^ self class
		vector:	vector * anAffineSceneRudesheim determinant sign
		w:	self w.
]

{ #category : 'converting' }
QuaternionSceneRudesheim >> asAffineWithTranslation: anArray [
	|
		xx
		yy
		zz
		xy
		xz
		yz
		wx
		wy
		wz
	|

	xx := self x * self x.
	yy := self y * self y.
	zz := self z * self z.
	xy := self x * self y.
	xz := self x * self z.
	yz := self y * self z.
	wx := self w * self x.
	wy := self w * self y.
	wz := self w * self z.

	^ Rudesheim Scene Affine
		rows:
		{
			( 1 - ( 2 * ( yy + zz ) ) ).
			( 2 * ( xy - wz ) ).
			( 2 * ( xz + wy ) ).
			anArray first.
			( 2 * ( xy + wz ) ).
			( 1 - ( 2 * ( xx + zz ) ) ).
			( 2 * ( yz - wx ) ).
			anArray second.
			( 2 * ( xz - wy ) ).
			( 2 * ( yz + wx ) ).
			( 1 - ( 2 * ( xx + yy ) ) ).
			anArray third
		}.
]

{ #category : 'accessing' }
QuaternionSceneRudesheim >> conjugate [
	^ self class
		vector:	self vector negated
		w:	self w.
]

{ #category : 'transforming' }
QuaternionSceneRudesheim >> alignedTo: aReferenceQuaternionSceneRudesheim [
	"q and its negation are the same rotation: take the one on the side of the reference"
	( self asArray * aReferenceQuaternionSceneRudesheim asArray ) sum < 0
		ifFalse:
		[
			^ self.
		].

	^ self class
		vector:	self vector negated
		w:	self w negated.
]

{ #category : 'transforming' }
QuaternionSceneRudesheim >> interpolatedTo: aTargetQuaternionSceneRudesheim
by: aFractionNumber [
	"written by component: this runs for every track of every frame, where speed comes first"
	|
		other
		sign
		nx
		ny
		nz
		nw
		length
	|

	other := aTargetQuaternionSceneRudesheim.
	"q and its negation are the same rotation: take the one on the side of self"
	sign := 1.

	( self x * other x ) + ( self y * other y ) + ( self z * other z ) + ( self w * other w ) < 0
		ifTrue:
		[
			sign := -1.
		].

	nx :=
	( sign * other x ) - self x * aFractionNumber + self x.

	ny :=
	( sign * other y ) - self y * aFractionNumber + self y.

	nz :=
	( sign * other z ) - self z * aFractionNumber + self z.

	nw :=
	( sign * other w ) - self w * aFractionNumber + self w.

	length :=
	(
		( nx * nx ) + ( ny * ny ) + ( nz * nz ) + ( nw * nw )
	) sqrt.

	^ self class
		x:	nx / length
		y:	ny / length
		z:	nz / length
		w:	nw / length.
]

{ #category : 'instance creation' }
QuaternionSceneRudesheim class >> axis: anArray
angle: anAngleNumber [
	"the rotation by anAngleNumber radians about a unit axis"
	|
		half
	|

	half := anAngleNumber / 2.

	^ self
		vector:	anArray * half sin
		w:	half cos.
]

{ #category : 'instance creation' }
QuaternionSceneRudesheim class >> axisNumber: anAxisInteger
angle: anAngleNumber [
	"the rotation about the x, y or z axis: 1, 2 or 3"
	|
		axis
	|

	axis := #( 0 0 0 ) copy.

	axis
		at:	anAxisInteger
		put:	1.

	^ self
		axis:	axis
		angle:	anAngleNumber.
]

{ #category : 'transforming' }
QuaternionSceneRudesheim >> scaledBy: aNumber [
	"the same axis, aNumber times the angle of the shorter turn"
	|
		short
		sine
	|

	short :=
		self
			alignedTo:	self class new.

	sine := short vector lengthRudesheim.

	sine < 1.0e-9
		ifTrue:
		[
			^ self class new.
		].

	^ self class
		axis:	short vector / sine
		angle:
			2 *
			(
				sine
					arcTan:	short w
			) * aNumber.
]

{ #category : 'transforming' }
QuaternionSceneRudesheim >> sphericallyInterpolatedTo: aTargetQuaternionSceneRudesheim
by: aFractionNumber [
	^ self *
	(
		self conjugate * aTargetQuaternionSceneRudesheim
			scaledBy:	aFractionNumber
	).
]

{ #category : 'transforming' }
QuaternionSceneRudesheim >> rotate: anArray [
	"v + w t + q x t, where t = 2 q x v.
	Written by component: this runs for every bone of every frame, where speed comes first"
	|
		tx
		ty
		tz
	|

	tx :=
		2 *
		(
			( self y * anArray third ) - ( self z * anArray second )
		).

	ty :=
		2 *
		(
			( self z * anArray first ) - ( self x * anArray third )
		).

	tz :=
		2 *
		(
			( self x * anArray second ) - ( self y * anArray first )
		).

	^
	{
		( anArray first + ( self w * tx ) + ( self y * tz ) - ( self z * ty ) ).
		( anArray second + ( self w * ty ) + ( self z * tx ) - ( self x * tz ) ).
		( anArray third + ( self w * tz ) + ( self x * ty ) - ( self y * tx ) )
	}.
]

{ #category : 'instance creation' }
QuaternionSceneRudesheim class >> vector: anArray
w: aNumber [
	^ self
		x:	anArray first
		y:	anArray second
		z:	anArray third
		w:	aNumber.
]

{ #category : 'accessing' }
QuaternionSceneRudesheim >> vector [
	^
	{
		self x.
		self y.
		self z
	}.
]

{ #category : 'initialization' }
QuaternionSceneRudesheim >> setX: anXNumber
y: aYNumber
z: aZNumber
w: aWNumber [
	x := anXNumber.
	y := aYNumber.
	z := aZNumber.
	w := aWNumber.
]

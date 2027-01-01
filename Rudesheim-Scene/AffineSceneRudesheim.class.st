"
A 3 x 4 row major affine transform.
"
Class {
	#name : 'AffineSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'rows'
	],
	#category : 'Rudesheim-Scene-Math',
	#package : 'Rudesheim-Scene',
	#tag : 'Math'
}

{ #category : 'defaults' }
AffineSceneRudesheim >> defaultRows [
	^ #( 1 0 0 0 0 1 0 0 0 0 1 0 ).
]

{ #category : 'accessing' }
AffineSceneRudesheim >> rows [
	^ rows
		ifNil:
		[
			rows := self defaultRows.
		].
]

{ #category : 'instance creation' }
AffineSceneRudesheim class >> rows: anArray [
	^ self new
		setRows:	anArray;
		yourself.
]

{ #category : 'instance creation' }
AffineSceneRudesheim class >> identity [
	^ self new.
]

{ #category : 'instance creation' }
AffineSceneRudesheim class >> scaleX: anXNumber
y: aYNumber
z: aZNumber [
	^ self
		rows:
		{
			anXNumber.
			0.
			0.
			0.
			0.
			aYNumber.
			0.
			0.
			0.
			0.
			aZNumber.
			0
		}.
]

{ #category : 'instance creation' }
AffineSceneRudesheim class >> columnMajor4x4: anArray [
	^ self
		rows:
		(
			#( 1 5 9 13 2 6 10 14 3 7 11 15 )
				collect:
				[ :each |
					anArray
						at:	each.
				]
		).
]

{ #category : 'accessing' }
AffineSceneRudesheim >> atRow: aRowInteger
column: aColumnInteger [
	^ self rows
		at:	( aRowInteger - 1 ) * 4 + aColumnInteger.
]

{ #category : 'accessing' }
AffineSceneRudesheim >> translation [
	^
	{
		self rows
			at:	4.
		self rows
			at:	8.
		self rows
			at:	12
	}.
]

{ #category : 'transforming' }
AffineSceneRudesheim >> transformVector: anArray [
	^ #( 1 2 3 )
		collect:
		[ :each |
			(
				(
					self
						row:	each
				) * anArray
			) sum.
		].
]

{ #category : 'transforming' }
AffineSceneRudesheim >> transformPoint: anArray [
	^
	(
		self
			transformVector:	anArray
	) + self translation.
]

{ #category : 'transforming' }
AffineSceneRudesheim >> composedWith: anAffineSceneRudesheim [
	|
		columns
		moved
	|

	columns :=
		#( 1 2 3 )
			collect:
			[ :each |
				self
					transformVector:
					(
						anAffineSceneRudesheim
							column:	each
					).
			].

	moved :=
		self
			transformPoint:	anAffineSceneRudesheim translation.

	^ self class
		rows:
		(
			#( 1 2 3 )
				flatCollect:
				[ :row |
					(
						columns
							collect:
							[ :each |
								each
									at:	row.
							]
					) ,
					{
						moved
							at:	row
					}.
				]
		) asArray.
]

{ #category : 'accessing' }
AffineSceneRudesheim >> cofactors [
	"each row is the cross product of the other two rows"
	^ #( ( 2 3 ) ( 3 1 ) ( 1 2 ) )
		collect:
		[ :each |
			(
				self
					row:	each first
			)
				crossRudesheim:
				(
					self
						row:	each second
				).
		].
]

{ #category : 'accessing' }
AffineSceneRudesheim >> determinant [
	^
	(
		(
			self
				row:	1
		) * self cofactors first
	) sum.
]

{ #category : 'transforming' }
AffineSceneRudesheim >> transformNormal: anArray [
	|
		sign
	|

	sign := self determinant sign.

	^
	(
		self cofactors
			collect:
			[ :each |
				sign * ( each * anArray ) sum.
			]
	) normalizedRudesheim.
]

{ #category : 'transforming' }
AffineSceneRudesheim >> inverse [
	|
		determinant
		cofactors
		linear
		back
	|

	determinant := self determinant.

	0 = determinant
		ifTrue:
		[
			ZeroDivide
				signalWithDividend:	1.
		].

	cofactors := self cofactors.

	linear :=
		#( 1 2 3 )
			collect:
			[ :row |
				(
					cofactors
						collect:
						[ :each |
							each
								at:	row.
						]
				) / determinant.
			].

	back :=
		linear
			collect:
			[ :each |
				( each * self translation ) sum negated.
			].

	^ self class
		rows:
		(
			#( 1 2 3 )
				flatCollect:
				[ :row |
					(
						linear
							at:	row
					) ,
					{
						back
							at:	row
					}.
				]
		) asArray.
]

{ #category : 'testing' }
AffineSceneRudesheim >> checkRigid [
	|
		scaled
	|

	scaled :=
	(
		#( 1 2 3 )
			collect:
			[ :each |
				(
					self
						column:	each
				) squared sum.
			]
	)
		reject:
		[ :each |
			( each - 1 ) abs <= 0.01.
		].

	scaled
		ifNotEmpty:
		[
			self
				error:	'a bone transform has a scale: ' , scaled first sqrt printString.
		].
]

{ #category : 'accessing' }
AffineSceneRudesheim >> row: aRowInteger [
	|
		start
	|

	start :=
	( ( aRowInteger - 1 ) ) * 4.

	^ self rows
		copyFrom:	start + 1
		to:	start + 3.
]

{ #category : 'accessing' }
AffineSceneRudesheim >> column: aColumnInteger [
	^ #( 1 2 3 )
		collect:
		[ :each |
			self
				atRow:	each
				column:	aColumnInteger.
		].
]

{ #category : 'initialization' }
AffineSceneRudesheim >> setRows: anArray [
	rows := anArray.
]

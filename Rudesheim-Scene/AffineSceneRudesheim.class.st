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
	^ rows ifNil: [ rows := self defaultRows ].
]

{ #category : 'accessing' }
AffineSceneRudesheim >> rows: anArray [
	rows := anArray.
]

{ #category : 'instance creation' }
AffineSceneRudesheim class >> rows: anArray [
	^ self new
		rows: anArray;
		yourself.
]

{ #category : 'instance creation' }
AffineSceneRudesheim class >> identity [
	^ self new.
]

{ #category : 'instance creation' }
AffineSceneRudesheim class >> scaleX: anXNumber y: aYNumber z: aZNumber [
	^ self rows: { anXNumber. 0. 0. 0. 0. aYNumber. 0. 0. 0. 0. aZNumber. 0 }.
]

{ #category : 'instance creation' }
AffineSceneRudesheim class >> columnMajor4x4: anArray [
	^ self rows: (#( 1 5 9 13 2 6 10 14 3 7 11 15 ) collect: [ :each | anArray at: each ]).
]

{ #category : 'accessing' }
AffineSceneRudesheim >> atRow: aRowInteger column: aColumnInteger [
	^ self rows at: aRowInteger - 1 * 4 + aColumnInteger.
]

{ #category : 'accessing' }
AffineSceneRudesheim >> translation [
	^ { self rows at: 4. self rows at: 8. self rows at: 12 }.
]

{ #category : 'transforming' }
AffineSceneRudesheim >> transformVector: anArray [
	^ #( 1 2 3 ) collect:
	[ :row |
		(1 to: 3) inject: 0 into: [ :sum :column | sum + ((self atRow: row column: column) * (anArray at: column)) ].
	].
]

{ #category : 'transforming' }
AffineSceneRudesheim >> transformPoint: anArray [
	^ (self transformVector: anArray) + self translation.
]

{ #category : 'transforming' }
AffineSceneRudesheim >> composedWith: anAffineSceneRudesheim [
	|
		columns
		moved
	|

	columns := #( 1 2 3 ) collect:
	[ :column |
		self transformVector: (#( 1 2 3 ) collect: [ :row | anAffineSceneRudesheim atRow: row column: column ]).
	].
	moved := self transformPoint: anAffineSceneRudesheim translation.

	^ self class rows:
		((#( 1 2 3 ) flatCollect: [ :row | (columns collect: [ :each | each at: row ]) , { moved at: row } ]) asArray).
]

{ #category : 'accessing' }
AffineSceneRudesheim >> cofactors [
	^ #( 1 2 3 ) collect:
	[ :row |
		#( 1 2 3 ) collect:
		[ :column |
			((self atRow: row \\ 3 + 1 column: column \\ 3 + 1) * (self atRow: row + 1 \\ 3 + 1 column: column + 1 \\ 3 + 1))
				- ((self atRow: row \\ 3 + 1 column: column + 1 \\ 3 + 1) * (self atRow: row + 1 \\ 3 + 1 column: column \\ 3 + 1)).
		].
	].
]

{ #category : 'accessing' }
AffineSceneRudesheim >> determinant [
	|
		cofactors
	|

	cofactors := self cofactors.

	^ (1 to: 3) inject: 0 into: [ :sum :column | sum + ((self atRow: 1 column: column) * (cofactors first at: column)) ].
]

{ #category : 'transforming' }
AffineSceneRudesheim >> transformNormal: anArray [
	|
		sign
		moved
		length
	|

	sign := self determinant sign.
	moved := self cofactors collect:
	[ :each |
		sign * ((1 to: 3) inject: 0 into: [ :sum :column | sum + ((each at: column) * (anArray at: column)) ]).
	].
	length := (moved inject: 0 into: [ :sum :each | sum + (each * each) ]) sqrt.
	0 = length ifTrue: [ ^ moved ].

	^ moved / length.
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
	0 = determinant ifTrue: [ ZeroDivide signalWithDividend: 1 ].
	cofactors := self cofactors.
	linear := #( 1 2 3 ) collect: [ :row | #( 1 2 3 ) collect: [ :column | ((cofactors at: column) at: row) / determinant ] ].
	back := linear collect:
	[ :each |
		((1 to: 3) inject: 0 into: [ :sum :column | sum + ((each at: column) * (self translation at: column)) ]) negated.
	].

	^ self class rows: ((#( 1 2 3 ) flatCollect: [ :row | (linear at: row) , { back at: row } ]) asArray).
]

{ #category : 'testing' }
AffineSceneRudesheim >> checkRigid [
	#( 1 2 3 ) do:
	[ :column |
		|
			squared
		|

		squared := (1 to: 3) inject: 0 into: [ :sum :row | sum + (self atRow: row column: column) squared ].
		0.01 < (squared - 1) abs ifTrue: [ Error signal: 'a bone transform has a scale: ' , squared sqrt printString ].
	].
]

"
How the numbers of a source file are meant. basis turns its axes into right handed Y up facing +Z. isFrontClockwise: the front face of a triangle lies against the cross product of its edges.
"
Class {
	#name : 'ConventionSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'unit',
		'basis',
		'isFrontClockwise',
		'isColorLinear'
	],
	#category : 'Rudesheim-Scene-Import-Source',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Source'
}

{ #category : 'defaults' }
ConventionSceneRudesheim >> defaultUnit [
	^ 1.
]

{ #category : 'accessing' }
ConventionSceneRudesheim >> unit [
	^ unit
		ifNil:
		[
			unit := self defaultUnit.
		].
]

{ #category : 'accessing' }
ConventionSceneRudesheim >> unit: aNumber [
	unit := aNumber.
]

{ #category : 'defaults' }
ConventionSceneRudesheim >> defaultBasis [
	^ Rudesheim Scene Affine identity.
]

{ #category : 'accessing' }
ConventionSceneRudesheim >> basis [
	^ basis
		ifNil:
		[
			basis := self defaultBasis.
		].
]

{ #category : 'accessing' }
ConventionSceneRudesheim >> basis: anAffineSceneRudesheim [
	basis := anAffineSceneRudesheim.
]

{ #category : 'defaults' }
ConventionSceneRudesheim >> defaultIsFrontClockwise [
	^ false.
]

{ #category : 'accessing' }
ConventionSceneRudesheim >> isFrontClockwise [
	^ isFrontClockwise
		ifNil:
		[
			isFrontClockwise := self defaultIsFrontClockwise.
		].
]

{ #category : 'accessing' }
ConventionSceneRudesheim >> isFrontClockwise: aBoolean [
	isFrontClockwise := aBoolean.
]

{ #category : 'defaults' }
ConventionSceneRudesheim >> defaultIsColorLinear [
	^ false.
]

{ #category : 'accessing' }
ConventionSceneRudesheim >> isColorLinear [
	^ isColorLinear
		ifNil:
		[
			isColorLinear := self defaultIsColorLinear.
		].
]

{ #category : 'accessing' }
ConventionSceneRudesheim >> conversion [
	^
	(
		Rudesheim Scene Affine
			scaleX:	self unit
			y:	self unit
			z:	self unit
	)
		composedWith:	self basis.
]

{ #category : 'converting' }
ConventionSceneRudesheim >> color: anArray [
	self isColorLinear
		ifFalse:
		[
			^ anArray.
		].

	^ anArray
		collectWithIndex:
		[ :each :index |
			|
				value
			|

			value := 12.92 * each.

			0.0031308 < each
				ifTrue:
				[
					value :=
						1.055 *
						(
							each
								raisedTo:	1 / 2.4
						) - 0.055.
				].

			4 = index
				ifTrue:
				[
					value := each.
				].

			value.
		].
]

{ #category : 'instance creation' }
ConventionSceneRudesheim class >> unit: aUnitNumber
basis: aBasisAffineSceneRudesheim [
	^ self new
		setUnit:	aUnitNumber
		basis:	aBasisAffineSceneRudesheim;
		yourself.
]

{ #category : 'instance creation' }
ConventionSceneRudesheim class >> isColorLinear: aBoolean [
	^ self new
		setIsColorLinear:	aBoolean;
		yourself.
]

{ #category : 'initialization' }
ConventionSceneRudesheim >> setUnit: aUnitNumber
basis: aBasisAffineSceneRudesheim [
	unit := aUnitNumber.
	basis := aBasisAffineSceneRudesheim.
]

{ #category : 'initialization' }
ConventionSceneRudesheim >> setIsColorLinear: aBoolean [
	isColorLinear := aBoolean.
]

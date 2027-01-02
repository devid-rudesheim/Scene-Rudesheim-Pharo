"
The easing of one channel between two keys: a cubic Bezier from (0, 0) to (1, 1).
"
Class {
	#name : 'CurveSceneVmdRudesheim',
	#superclass : 'Object',
	#instVars : [
		'firstX',
		'firstY',
		'secondX',
		'secondY'
	],
	#category : 'Rudesheim-Scene-Vmd-Reading',
	#package : 'Rudesheim-Scene-Vmd',
	#tag : 'Reading'
}

{ #category : 'defaults' }
CurveSceneVmdRudesheim >> defaultFirstX [
	^ 20 / 127.
]

{ #category : 'accessing' }
CurveSceneVmdRudesheim >> firstX [
	^ firstX
		ifNil:
		[
			firstX := self defaultFirstX.
		].
]

{ #category : 'defaults' }
CurveSceneVmdRudesheim >> defaultFirstY [
	^ 20 / 127.
]

{ #category : 'accessing' }
CurveSceneVmdRudesheim >> firstY [
	^ firstY
		ifNil:
		[
			firstY := self defaultFirstY.
		].
]

{ #category : 'defaults' }
CurveSceneVmdRudesheim >> defaultSecondX [
	^ 107 / 127.
]

{ #category : 'accessing' }
CurveSceneVmdRudesheim >> secondX [
	^ secondX
		ifNil:
		[
			secondX := self defaultSecondX.
		].
]

{ #category : 'defaults' }
CurveSceneVmdRudesheim >> defaultSecondY [
	^ 107 / 127.
]

{ #category : 'accessing' }
CurveSceneVmdRudesheim >> secondY [
	^ secondY
		ifNil:
		[
			secondY := self defaultSecondY.
		].
]

{ #category : 'instance creation' }
CurveSceneVmdRudesheim class >> bytes: aByteArray
at: anOffsetInteger [
	^ self new
		setBytes:	aByteArray
		at:	anOffsetInteger;
		yourself.
]

{ #category : 'private' }
CurveSceneVmdRudesheim >> bezier: aParameterNumber
first: aFirstNumber
second: aSecondNumber [
	|
		rest
		triple
	|

	rest := 1 - aParameterNumber.
	triple := 3 * rest.
	^ ( triple * rest * aParameterNumber * aFirstNumber ) + ( triple * aParameterNumber * aParameterNumber * aSecondNumber ) + ( aParameterNumber * aParameterNumber * aParameterNumber ).
]

{ #category : 'evaluating' }
CurveSceneVmdRudesheim >> valueAt: aFractionNumber [
	"y of the curve where x is aFractionNumber, found by bisection"
	|
		low
		high
		halfway
	|

	low := 0.0.
	high := 1.0.

	halfway :=
	[
		( ( low + high ) ) / 2.
	].

	20
		timesRepeat:
		[
			|
				middle
				isShort
			|

			middle := halfway value.

			isShort :=
			(
				self
					bezier:	middle
					first:	self firstX
					second:	self secondX
			) < aFractionNumber.

			isShort
				ifTrue:
				[
					low := middle.
				].

			isShort
				ifFalse:
				[
					high := middle.
				].
		].

	^ self
		bezier:	halfway value
		first:	self firstY
		second:	self secondY.
]

{ #category : 'initialization' }
CurveSceneVmdRudesheim >> setBytes: aByteArray
at: anOffsetInteger [
	"x1 y1 x2 y2 lie 4 bytes apart, each 0 to 127"
	firstX :=
	(
		aByteArray
			at:	anOffsetInteger
	) / 127.

	firstY :=
	(
		aByteArray
			at:	anOffsetInteger + 4
	) / 127.

	secondX :=
	(
		aByteArray
			at:	anOffsetInteger + 8
	) / 127.

	secondY :=
	(
		aByteArray
			at:	anOffsetInteger + 12
	) / 127.
]

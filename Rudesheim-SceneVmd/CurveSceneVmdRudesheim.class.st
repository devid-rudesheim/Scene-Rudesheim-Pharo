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
	#category : 'Rudesheim-SceneVmd-Reading',
	#package : 'Rudesheim-SceneVmd',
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

{ #category : 'accessing' }
CurveSceneVmdRudesheim >> firstX: aNumber [
	firstX := aNumber.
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

{ #category : 'accessing' }
CurveSceneVmdRudesheim >> firstY: aNumber [
	firstY := aNumber.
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

{ #category : 'accessing' }
CurveSceneVmdRudesheim >> secondX: aNumber [
	secondX := aNumber.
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

{ #category : 'accessing' }
CurveSceneVmdRudesheim >> secondY: aNumber [
	secondY := aNumber.
]

{ #category : 'instance creation' }
CurveSceneVmdRudesheim class >> bytes: aByteArray
at: anOffsetInteger [
	"x1 y1 x2 y2 lie 4 bytes apart, each 0 to 127"
	^ self new
		firstX:
		(
			aByteArray
				at:	anOffsetInteger
		) / 127;
		firstY:
		(
			aByteArray
				at:	anOffsetInteger + 4
		) / 127;
		secondX:
		(
			aByteArray
				at:	anOffsetInteger + 8
		) / 127;
		secondY:
		(
			aByteArray
				at:	anOffsetInteger + 12
		) / 127;
		yourself.
]

{ #category : 'private' }
CurveSceneVmdRudesheim >> bezier: aParameterNumber
first: aFirstNumber
second: aSecondNumber [
	|
		rest
	|

	rest := 1 - aParameterNumber.
	^ ( 3 * rest * rest * aParameterNumber * aFirstNumber ) + ( 3 * rest * aParameterNumber * aParameterNumber * aSecondNumber ) + ( aParameterNumber * aParameterNumber * aParameterNumber ).
]

{ #category : 'evaluating' }
CurveSceneVmdRudesheim >> valueAt: aFractionNumber [
	"y of the curve where x is aFractionNumber, found by bisection"
	|
		low
		high
		middle
	|

	low := 0.0.
	high := 1.0.

	20
		timesRepeat:
		[
			middle :=
			( ( low + high ) ) / 2.

			(
				self
					bezier:	middle
					first:	self firstX
					second:	self secondX
			) < aFractionNumber
				ifTrue:
				[
					low := middle.
				].

			(
				self
					bezier:	middle
					first:	self firstX
					second:	self secondX
			) < aFractionNumber
				ifFalse:
				[
					high := middle.
				].
		].

	^ self
		bezier:	( low + high ) / 2
		first:	self firstY
		second:	self secondY.
]

"
One bone turned by inverse kinematics. lower and upper: Euler angles in radians in file coordinates, empty when the turn is free.
"
Class {
	#name : 'LinkSceneVmdRudesheim',
	#superclass : 'Object',
	#instVars : [
		'bone',
		'lower',
		'upper'
	],
	#category : 'Rudesheim-Scene-Vmd-Rig',
	#package : 'Rudesheim-Scene-Vmd',
	#tag : 'Rig'
}

{ #category : 'defaults' }
LinkSceneVmdRudesheim >> defaultBone [
	^ self
		error:	'bone is not set'.
]

{ #category : 'accessing' }
LinkSceneVmdRudesheim >> bone [
	^ bone
		ifNil:
		[
			bone := self defaultBone.
		].
]

{ #category : 'accessing' }
LinkSceneVmdRudesheim >> bone: anInteger [
	bone := anInteger.
]

{ #category : 'defaults' }
LinkSceneVmdRudesheim >> defaultLower [
	^ #(  ).
]

{ #category : 'accessing' }
LinkSceneVmdRudesheim >> lower [
	^ lower
		ifNil:
		[
			lower := self defaultLower.
		].
]

{ #category : 'accessing' }
LinkSceneVmdRudesheim >> lower: anArray [
	lower := anArray.
]

{ #category : 'defaults' }
LinkSceneVmdRudesheim >> defaultUpper [
	^ #(  ).
]

{ #category : 'accessing' }
LinkSceneVmdRudesheim >> upper [
	^ upper
		ifNil:
		[
			upper := self defaultUpper.
		].
]

{ #category : 'accessing' }
LinkSceneVmdRudesheim >> upper: anArray [
	upper := anArray.
]

{ #category : 'testing' }
LinkSceneVmdRudesheim >> isLimited [
	^ self lower isEmpty not.
]

{ #category : 'testing' }
LinkSceneVmdRudesheim >> isAxisFree: anAxisInteger [
	(
		self lower
			at:	anAxisInteger
	) = 0
		ifFalse:
		[
			^ true.
		].

	^
	(
		(
			self upper
				at:	anAxisInteger
		) = 0
	) not.
]

{ #category : 'accessing' }
LinkSceneVmdRudesheim >> singleAxis [
	"1, 2 or 3 when only that axis may turn, else 0"
	|
		free
	|

	free :=
		#( 1 2 3 )
			select:
			[ :each |
				self
					isAxisFree:	each.
			].

	free size = 1
		ifFalse:
		[
			^ 0.
		].

	^ free first.
]

{ #category : 'instance creation' }
LinkSceneVmdRudesheim class >> bone: aBoneInteger [
	^ self new
		setBone:	aBoneInteger;
		yourself.
]

{ #category : 'initialization' }
LinkSceneVmdRudesheim >> setBone: aBoneInteger [
	bone := aBoneInteger.
]

{ #category : 'accessing' }
LinkSceneVmdRudesheim >> side: anAngleNumber
onAxis: anAxisInteger [
	"the angle or its opposite, whichever suits the range of the axis"
	|
		lower
		upper
		middle
	|

	lower :=
		self lower
			at:	anAxisInteger.

	upper :=
		self upper
			at:	anAxisInteger.

	(
		anAngleNumber
			between:	lower
			and:	upper
	)
		ifTrue:
		[
			^ anAngleNumber.
		].

	(
		anAngleNumber negated
			between:	lower
			and:	upper
	)
		ifTrue:
		[
			^ anAngleNumber negated.
		].

	middle :=
	( ( lower + upper ) ) / 2.

	( middle - anAngleNumber ) abs > ( middle + anAngleNumber ) abs
		ifTrue:
		[
			^ anAngleNumber negated.
		].

	^ anAngleNumber.
]

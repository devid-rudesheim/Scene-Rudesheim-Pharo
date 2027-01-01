"
The keys of one name, sorted by frame.
"
Class {
	#name : 'KeysSceneVmdRudesheim',
	#superclass : 'Object',
	#instVars : [
		'keys'
	],
	#category : 'Rudesheim-Scene-Vmd-Reading',
	#package : 'Rudesheim-Scene-Vmd',
	#tag : 'Reading'
}

{ #category : 'defaults' }
KeysSceneVmdRudesheim >> defaultKeys [
	^ OrderedCollection new.
]

{ #category : 'accessing' }
KeysSceneVmdRudesheim >> keys [
	^ keys
		ifNil:
		[
			keys := self defaultKeys.
		].
]

{ #category : 'accessing' }
KeysSceneVmdRudesheim >> keys: anOrderedCollection [
	keys := anOrderedCollection.
]

{ #category : 'building' }
KeysSceneVmdRudesheim >> add: aKeyObject [
	self keys
		add:	aKeyObject.
]

{ #category : 'building' }
KeysSceneVmdRudesheim >> sort [
	keys :=
		self keys
			asSortedCollection:
			[ :first :second |
				first frame <= second frame.
			].

	keys := keys asArray.
]

{ #category : 'accessing' }
KeysSceneVmdRudesheim >> indexAt: aFrameNumber [
	"the last key at or before the frame, 0 when the frame is before all"
	|
		low
		high
		middle
	|

	low := 0.
	high := self keys size.
	[
		low < high.
	]
		whileTrue:
		[
			middle :=
			( ( low + high + 1 ) ) // 2.

			(
				self keys
					at:	middle
			) frame <= aFrameNumber
				ifTrue:
				[
					low := middle.
				].

			aFrameNumber <
			(
				self keys
					at:	middle
			) frame
				ifTrue:
				[
					high := middle - 1.
				].
		].

	^ low.
]

{ #category : 'accessing' }
KeysSceneVmdRudesheim >> lastFrame [
	^ self keys
		inject:	0
		into:
		[ :last :each |
			last
				max:	each frame.
		].
]

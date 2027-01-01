"
Bytes of a file read from the start to the end.
"
Class {
	#name : 'ByteStreamSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'bytes',
		'position'
	],
	#category : 'Rudesheim-Scene-Import-Source',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Source'
}

{ #category : 'defaults' }
ByteStreamSceneRudesheim >> defaultBytes [
	^ self
		error:	'bytes is not set'.
]

{ #category : 'accessing' }
ByteStreamSceneRudesheim >> bytes [
	^ bytes
		ifNil:
		[
			bytes := self defaultBytes.
		].
]

{ #category : 'defaults' }
ByteStreamSceneRudesheim >> defaultPosition [
	^ 0.
]

{ #category : 'accessing' }
ByteStreamSceneRudesheim >> position [
	^ position
		ifNil:
		[
			position := self defaultPosition.
		].
]

{ #category : 'reading' }
ByteStreamSceneRudesheim >> next: aCountInteger [
	|
		start
		end
	|

	start := self position.
	end := start + aCountInteger.

	self bytes size < end
		ifTrue:
		[
			self
				error:	'unexpected end of the file'.
		].

	position := end.

	^ self bytes
		copyFrom:	start + 1
		to:	end.
]

{ #category : 'reading' }
ByteStreamSceneRudesheim >> nextUnsigned: aSizeInteger [
	"little endian"
	^
	(
		self
			next:	aSizeInteger
	)
		integerAt:	1
		size:	aSizeInteger
		signed:	false.
]

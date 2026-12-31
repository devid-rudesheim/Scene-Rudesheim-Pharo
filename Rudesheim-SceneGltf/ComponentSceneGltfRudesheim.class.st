"
One glTF component type: how many bytes, how to read it and the divisor of a normalized integer.
"
Class {
	#name : 'ComponentSceneGltfRudesheim',
	#superclass : 'Object',
	#instVars : [
		'code',
		'size',
		'divisor',
		'reading'
	],
	#category : 'Rudesheim-SceneGltf-Reading',
	#package : 'Rudesheim-SceneGltf',
	#tag : 'Reading'
}

{ #category : 'defaults' }
ComponentSceneGltfRudesheim >> defaultCode [
	^ 5126.
]

{ #category : 'accessing' }
ComponentSceneGltfRudesheim >> code [
	^ code
		ifNil:
		[
			code := self defaultCode.
		].
]

{ #category : 'accessing' }
ComponentSceneGltfRudesheim >> code: anInteger [
	code := anInteger.
]

{ #category : 'defaults' }
ComponentSceneGltfRudesheim >> defaultSize [
	^ 4.
]

{ #category : 'accessing' }
ComponentSceneGltfRudesheim >> size [
	^ size
		ifNil:
		[
			size := self defaultSize.
		].
]

{ #category : 'accessing' }
ComponentSceneGltfRudesheim >> size: anInteger [
	size := anInteger.
]

{ #category : 'defaults' }
ComponentSceneGltfRudesheim >> defaultDivisor [
	^ 1.
]

{ #category : 'accessing' }
ComponentSceneGltfRudesheim >> divisor [
	^ divisor
		ifNil:
		[
			divisor := self defaultDivisor.
		].
]

{ #category : 'accessing' }
ComponentSceneGltfRudesheim >> divisor: aNumber [
	divisor := aNumber.
]

{ #category : 'defaults' }
ComponentSceneGltfRudesheim >> defaultReading [
	^
	[ :bytes :offset |
		bytes
			float32AtOffset:	offset.
	].
]

{ #category : 'accessing' }
ComponentSceneGltfRudesheim >> reading [
	^ reading
		ifNil:
		[
			reading := self defaultReading.
		].
]

{ #category : 'accessing' }
ComponentSceneGltfRudesheim >> reading: aBlockClosure [
	reading := aBlockClosure.
]

{ #category : 'instance creation' }
ComponentSceneGltfRudesheim class >> code: aCodeInteger
size: aSizeInteger
divisor: aDivisorNumber
reading: aReadingBlockClosure [
	^ self new
		code:	aCodeInteger;
		size:	aSizeInteger;
		divisor:	aDivisorNumber;
		reading:	aReadingBlockClosure;
		yourself.
]

{ #category : 'accessing' }
ComponentSceneGltfRudesheim class >> all [
	^
	{
		self
			code:	5120
			size:	1
			divisor:	127
			reading:
			[ :bytes :offset |
				(
					(
						bytes
							at:	offset + 1
					) + 128 \\ 256
				) - 128.
			].
		self
			code:	5121
			size:	1
			divisor:	255
			reading:
			[ :bytes :offset |
				bytes
					at:	offset + 1.
			].
		self
			code:	5122
			size:	2
			divisor:	32767
			reading:
			[ :bytes :offset |
				bytes
					signedShortAt:	offset + 1.
			].
		self
			code:	5123
			size:	2
			divisor:	65535
			reading:
			[ :bytes :offset |
				bytes
					unsignedShortAt:	offset + 1.
			].
		self
			code:	5125
			size:	4
			divisor:	4294967295
			reading:
			[ :bytes :offset |
				bytes
					unsignedLongAt:	offset + 1.
			].
		self
			code:	5126
			size:	4
			divisor:	1
			reading:
			[ :bytes :offset |
				bytes
					float32AtOffset:	offset.
			]
	}.
]

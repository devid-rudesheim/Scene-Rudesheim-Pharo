"
Reads and writes groups of little endian 32 bit floats in a ByteArray.
"
Class {
	#name : 'BytesSceneRudesheim',
	#superclass : 'Object',
	#category : 'Rudesheim-Scene-Math',
	#package : 'Rudesheim-Scene',
	#tag : 'Math'
}

{ #category : 'accessing' }
BytesSceneRudesheim class >> floats: aSourceByteArray
at: anIndexInteger
size: aSizeInteger [
	|
		values
		start
	|

	values :=
		Array
			new:	aSizeInteger.

	start :=
	( ( anIndexInteger * aSizeInteger - 1 ) ) * 4.

	1
		to:	aSizeInteger
		do:
		[ :each |
			values
				at:	each
				put:
				(
					aSourceByteArray
						float32AtOffset:	each * 4 + start
				).
		].

	^ values.
]

{ #category : 'accessing' }
BytesSceneRudesheim class >> floats: aTargetByteArray
at: anIndexInteger
put: aValueArray [
	aValueArray
		doWithIndex:
		[ :each :index |
			aTargetByteArray
				float32AtOffset:	( anIndexInteger * aValueArray size + index - 1 ) * 4
				put:	each asFloat.
		].
]

{ #category : 'instance creation' }
BytesSceneRudesheim class >> bytesOfFloats: aCollection [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	aCollection size * 4.

	aCollection asArray
		doWithIndex:
		[ :each :index |
			bytes
				float32AtOffset:	( index - 1 ) * 4
				put:	each asFloat.
		].

	^ bytes.
]

{ #category : 'instance creation' }
BytesSceneRudesheim class >> bytesOfIntegers: aCollection [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	aCollection size * 4.

	aCollection asArray
		doWithIndex:
		[ :each :index |
			bytes
				unsignedLongAt:	( index - 1 ) * 4 + 1
				put:	each.
		].

	^ bytes.
]

{ #category : 'converting' }
BytesSceneRudesheim class >> floatsOf: aByteArray [
	^
	(
		0
			to:	aByteArray size // 4 - 1
	) asArray
		collect:
		[ :each |
			aByteArray
				float32AtOffset:	each * 4.
		].
]

{ #category : 'converting' }
BytesSceneRudesheim class >> vectorsOf: aByteArray
size: aSizeInteger [
	"the floats of the whole array, cut into arrays of the size"
	^
	(
		0
			to:	aByteArray size // ( aSizeInteger * 4 ) - 1
	) asArray
		collect:
		[ :each |
			self
				floats:	aByteArray
				at:	each
				size:	aSizeInteger.
		].
]

{ #category : 'converting' }
BytesSceneRudesheim class >> unsignedShortsOf: aByteArray [
	^
	(
		0
			to:	aByteArray size // 2 - 1
	) asArray
		collect:
		[ :each |
			aByteArray
				unsignedShortAt:	each * 2 + 1.
		].
]

{ #category : 'converting' }
BytesSceneRudesheim class >> unsignedLongsOf: aByteArray [
	^
	(
		0
			to:	aByteArray size // 4 - 1
	) asArray
		collect:
		[ :each |
			aByteArray
				unsignedLongAt:	each * 4 + 1.
		].
]

{ #category : 'converting' }
BytesSceneRudesheim class >> bytesOfShorts: aCollection [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	aCollection size * 2.

	aCollection asArray
		doWithIndex:
		[ :each :index |
			bytes
				unsignedShortAt:	( index - 1 ) * 2 + 1
				put:	each.
		].

	^ bytes.
]

{ #category : 'converting' }
BytesSceneRudesheim class >> columnOf: aByteArray
at: aFirstInteger
size: aSizeInteger
stride: aStrideInteger [
	"the same bytes of every record, the records being one stride long"
	^ ByteArray
		streamContents:
		[ :stream |
			0
				to:	aByteArray size // aStrideInteger - 1
				do:
				[ :each |
					|
						start
					|

					start := each * aStrideInteger + aFirstInteger.

					stream
						nextPutAll:
						(
							aByteArray
								copyFrom:	start
								to:	start + aSizeInteger - 1
						).
				].
		].
]

{ #category : 'converting' }
BytesSceneRudesheim class >> bytesOfSignedIntegers: aCollection [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	aCollection size * 4.

	aCollection asArray
		doWithIndex:
		[ :each :index |
			bytes
				signedLongAt:	( index - 1 ) * 4 + 1
				put:	each.
		].

	^ bytes.
]

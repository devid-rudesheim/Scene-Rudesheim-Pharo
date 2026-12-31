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

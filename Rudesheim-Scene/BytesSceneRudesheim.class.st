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
BytesSceneRudesheim class >> floats: aSourceByteArray at: anIndexInteger size: aSizeInteger [
	^ (0 to: aSizeInteger - 1) asArray collect: [ :each | aSourceByteArray float32AtOffset: anIndexInteger * aSizeInteger + each * 4 ].
]

{ #category : 'accessing' }
BytesSceneRudesheim class >> floats: aTargetByteArray at: anIndexInteger put: aValueArray [
	aValueArray doWithIndex:
	[ :each :index |
		aTargetByteArray
			float32AtOffset:	anIndexInteger * aValueArray size + index - 1 * 4
			put:	each asFloat.
	].
]

{ #category : 'instance creation' }
BytesSceneRudesheim class >> bytesOfFloats: aCollection [
	|
		bytes
	|

	bytes := ByteArray new: aCollection size * 4.
	aCollection asArray doWithIndex: [ :each :index | bytes float32AtOffset: index - 1 * 4 put: each asFloat ].

	^ bytes.
]

{ #category : 'instance creation' }
BytesSceneRudesheim class >> bytesOfIntegers: aCollection [
	|
		bytes
	|

	bytes := ByteArray new: aCollection size * 4.
	aCollection asArray doWithIndex: [ :each :index | bytes unsignedLongAt: index - 1 * 4 + 1 put: each ].

	^ bytes.
]

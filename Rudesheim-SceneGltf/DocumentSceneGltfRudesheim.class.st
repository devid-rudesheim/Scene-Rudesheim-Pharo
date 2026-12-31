"
The JSON and the buffers of a .gltf or .glb file.
"
Class {
	#name : 'DocumentSceneGltfRudesheim',
	#superclass : 'Object',
	#instVars : [
		'file',
		'json',
		'binaryChunk',
		'buffers'
	],
	#category : 'Rudesheim-SceneGltf-Reading',
	#package : 'Rudesheim-SceneGltf',
	#tag : 'Reading'
}

{ #category : 'defaults' }
DocumentSceneGltfRudesheim >> defaultFile [
	^ self error: 'file is not set'.
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> file [
	^ file ifNil: [ file := self defaultFile ].
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> file: aFileReference [
	file := aFileReference.
]

{ #category : 'defaults' }
DocumentSceneGltfRudesheim >> defaultJson [
	^ self error: 'json is not set'.
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> json [
	^ json ifNil: [ json := self defaultJson ].
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> json: aDictionary [
	json := aDictionary.
]

{ #category : 'defaults' }
DocumentSceneGltfRudesheim >> defaultBinaryChunk [
	^ ByteArray new.
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> binaryChunk [
	^ binaryChunk ifNil: [ binaryChunk := self defaultBinaryChunk ].
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> binaryChunk: aByteArray [
	binaryChunk := aByteArray.
]

{ #category : 'defaults' }
DocumentSceneGltfRudesheim >> defaultBuffers [
	^ Dictionary new.
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> buffers [
	^ buffers ifNil: [ buffers := self defaultBuffers ].
]

{ #category : 'instance creation' }
DocumentSceneGltfRudesheim class >> onFile: aFileReference [
	|
		document
		bytes
		jsonSize
	|

	document := self new
		file: aFileReference;
		yourself.
	bytes := aFileReference binaryReadStreamDo: [ :stream | stream upToEnd ].
	(bytes beginsWith: 'glTF' asByteArray) ifFalse: [ ^ document json: (document parse: bytes); yourself ].
	jsonSize := bytes unsignedLongAt: 13.
	document json: (document parse: (bytes copyFrom: 21 to: 20 + jsonSize)).
	20 + jsonSize < bytes size
		ifTrue: [ document binaryChunk: (bytes copyFrom: 29 + jsonSize to: 28 + jsonSize + (bytes unsignedLongAt: 21 + jsonSize)) ].

	^ document.
]

{ #category : 'reading' }
DocumentSceneGltfRudesheim >> parse: aByteArray [
	^ self class parse: aByteArray.
]

{ #category : 'reading' }
DocumentSceneGltfRudesheim class >> parse: aByteArray [
	^ STONJSON fromString: aByteArray utf8Decoded.
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> list: aString [
	^ self json at: aString ifAbsent: [ #() ].
]

{ #category : 'reading' }
DocumentSceneGltfRudesheim >> bytesOfUri: aString [
	(aString beginsWith: 'data:') ifTrue: [ ^ (aString copyAfter: $,) base64Decoded ].
	(aString includesSubstring: '..') ifTrue: [ Error signal: 'a uri leaves the model folder' ].
	(aString beginsWith: '/') ifTrue: [ Error signal: 'a uri leaves the model folder' ].

	^ (self file parent resolveString: aString urlDecoded) binaryReadStreamDo: [ :stream | stream upToEnd ].
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> buffer: anInteger [
	^ self buffers at: anInteger ifAbsentPut:
	[
		|
			buffer
			bytes
		|

		buffer := (self list: 'buffers') at: anInteger + 1.
		bytes := self binaryChunk.
		(buffer includesKey: 'uri') ifTrue: [ bytes := self bytesOfUri: (buffer at: 'uri') ].
		bytes.
	].
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> bytesOfView: anInteger [
	|
		view
		offset
	|

	view := (self list: 'bufferViews') at: anInteger + 1.
	offset := view at: 'byteOffset' ifAbsent: [ 0 ].

	^ (self buffer: (view at: 'buffer')) copyFrom: offset + 1 to: offset + (view at: 'byteLength').
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> valuesOfAccessor: anInteger [
	|
		accessor
		component
		width
		view
		start
		stride
		divisor
		buffer
	|

	accessor := (self list: 'accessors') at: anInteger + 1.
	(accessor includesKey: 'sparse') ifTrue: [ Error signal: 'sparse accessors are not supported' ].
	component := ComponentSceneGltfRudesheim all detect: [ :each | each code = (accessor at: 'componentType') ].
	width := #( 1 2 3 4 16 ) at: (#( 'SCALAR' 'VEC2' 'VEC3' 'VEC4' 'MAT4' ) indexOf: (accessor at: 'type')).
	view := (self list: 'bufferViews') at: (accessor at: 'bufferView') + 1.
	start := (view at: 'byteOffset' ifAbsent: [ 0 ]) + (accessor at: 'byteOffset' ifAbsent: [ 0 ]).
	stride := view at: 'byteStride' ifAbsent: [ component size * width ].
	divisor := 1.
	(accessor at: 'normalized' ifAbsent: [ false ]) ifTrue: [ divisor := component divisor ].
	buffer := self buffer: (view at: 'buffer').

	^ (0 to: (accessor at: 'count') - 1) asArray flatCollect:
	[ :element |
		(0 to: width - 1) asArray collect:
		[ :each |
			|
				value
			|

			value := component reading value: buffer value: start + (element * stride) + (each * component size).
			value / divisor.
		].
	].
]

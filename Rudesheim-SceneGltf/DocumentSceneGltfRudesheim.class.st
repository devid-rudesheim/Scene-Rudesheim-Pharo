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
	^ self
		error:	'file is not set'.
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> file [
	^ file
		ifNil:
		[
			file := self defaultFile.
		].
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> file: aFileReference [
	file := aFileReference.
]

{ #category : 'defaults' }
DocumentSceneGltfRudesheim >> defaultJson [
	^ self
		error:	'json is not set'.
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> json [
	^ json
		ifNil:
		[
			json := self defaultJson.
		].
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
	^ binaryChunk
		ifNil:
		[
			binaryChunk := self defaultBinaryChunk.
		].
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
	^ buffers
		ifNil:
		[
			buffers := self defaultBuffers.
		].
]

{ #category : 'instance creation' }
DocumentSceneGltfRudesheim class >> onFile: aFileReference [
	|
		document
		bytes
		jsonSize
	|

	document :=
		self new
			file:	aFileReference;
			yourself.

	bytes :=
		aFileReference
			binaryReadStreamDo:
			[ :stream |
				stream upToEnd.
			].

	(
		bytes
			beginsWith:	'glTF' asByteArray
	)
		ifFalse:
		[
			^ document
				json:
				(
					document
						parse:	bytes
				);
				yourself.
		].

	jsonSize :=
		bytes
			unsignedLongAt:	13.

	document
		json:
		(
			document
				parse:
				(
					bytes
						copyFrom:	21
						to:	20 + jsonSize
				)
		).

	20 + jsonSize < bytes size
		ifTrue:
		[
			document
				binaryChunk:
				(
					bytes
						copyFrom:	29 + jsonSize
						to:
							28 + jsonSize +
							(
								bytes
									unsignedLongAt:	21 + jsonSize
							)
				).
		].

	^ document.
]

{ #category : 'reading' }
DocumentSceneGltfRudesheim >> parse: aByteArray [
	^ self class
		parse:	aByteArray.
]

{ #category : 'reading' }
DocumentSceneGltfRudesheim class >> parse: aByteArray [
	^ STONJSON
		fromString:	aByteArray utf8Decoded.
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> list: aString [
	^ self json
		at:	aString
		ifAbsent:
		[
			#(  ).
		].
]

{ #category : 'reading' }
DocumentSceneGltfRudesheim >> bytesOfUri: aString [
	(
		aString
			beginsWith:	'data:'
	)
		ifTrue:
		[
			^
			(
				aString
					copyAfter:	$,
			) base64Decoded.
		].

	(
		aString
			includesSubstring:	'..'
	)
		ifTrue:
		[
			Error
				signal:	'a uri leaves the model folder'.
		].

	(
		aString
			beginsWith:	'/'
	)
		ifTrue:
		[
			Error
				signal:	'a uri leaves the model folder'.
		].

	^
	(
		self file parent
			resolveString:	aString urlDecoded
	)
		binaryReadStreamDo:
		[ :stream |
			stream upToEnd.
		].
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> buffer: anInteger [
	^ self buffers
		at:	anInteger
		ifAbsentPut:
		[
			|
				buffer
				bytes
			|

			buffer :=
			(
				self
					list:	'buffers'
			)
				at:	anInteger + 1.

			bytes := self binaryChunk.

			(
				buffer
					includesKey:	'uri'
			)
				ifTrue:
				[
					bytes :=
						self
							bytesOfUri:
							(
								buffer
									at:	'uri'
							).
				].

			bytes.
		].
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> bytesOfView: anInteger [
	|
		view
		offset
	|

	view :=
	(
		self
			list:	'bufferViews'
	)
		at:	anInteger + 1.

	offset :=
		view
			at:	'byteOffset'
			ifAbsent:
			[
				0.
			].

	^
	(
		self
			buffer:
			(
				view
					at:	'buffer'
			)
	)
		copyFrom:	offset + 1
		to:
			offset +
			(
				view
					at:	'byteLength'
			).
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> componentOf: anInteger [
	^ Rudesheim Scene Gltf Component all
		detect:
		[ :each |
			each code = anInteger.
		].
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> values: aViewInteger
offset: anOffsetInteger
count: aCountInteger
width: aWidthInteger
component: aComponentSceneGltfRudesheim [
	|
		view
		start
		stride
		buffer
	|

	view :=
	(
		self
			list:	'bufferViews'
	)
		at:	aViewInteger + 1.

	start :=
	(
		view
			at:	'byteOffset'
			ifAbsent:
			[
				0.
			]
	) + anOffsetInteger.

	stride :=
		view
			at:	'byteStride'
			ifAbsent:
			[
				aComponentSceneGltfRudesheim size * aWidthInteger.
			].

	buffer :=
		self
			buffer:
			(
				view
					at:	'buffer'
			).

	^
	(
		0
			to:	aCountInteger - 1
	) asArray
		flatCollect:
		[ :element |
			(
				0
					to:	aWidthInteger - 1
			) asArray
				collect:
				[ :each |
					aComponentSceneGltfRudesheim reading
						value:	buffer
						value:	start + ( element * stride ) + ( each * aComponentSceneGltfRudesheim size ).
				].
		].
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> denseValuesOf: anAccessorDictionary
width: aWidthInteger
component: aComponentSceneGltfRudesheim [
	"an accessor without a view is all zeros until its sparse part fills it"
	(
		anAccessorDictionary
			includesKey:	'bufferView'
	)
		ifFalse:
		[
			^ Array
				new:
				(
					anAccessorDictionary
						at:	'count'
				) * aWidthInteger
				withAll:	0.
		].

	^ self
		values:
		(
			anAccessorDictionary
				at:	'bufferView'
		)
		offset:
		(
			anAccessorDictionary
				at:	'byteOffset'
				ifAbsent:
				[
					0.
				]
		)
		count:
		(
			anAccessorDictionary
				at:	'count'
		)
		width:	aWidthInteger
		component:	aComponentSceneGltfRudesheim.
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> apply: aSparseDictionary
to: aValueArray
width: aWidthInteger
component: aComponentSceneGltfRudesheim [
	|
		count
		indices
		values
		places
		replacements
	|

	count :=
		aSparseDictionary
			at:	'count'.

	indices :=
		aSparseDictionary
			at:	'indices'.

	values :=
		aSparseDictionary
			at:	'values'.

	places :=
		self
			values:
			(
				indices
					at:	'bufferView'
			)
			offset:
			(
				indices
					at:	'byteOffset'
					ifAbsent:
					[
						0.
					]
			)
			count:	count
			width:	1
			component:
			(
				self
					componentOf:
					(
						indices
							at:	'componentType'
					)
			).

	replacements :=
		self
			values:
			(
				values
					at:	'bufferView'
			)
			offset:
			(
				values
					at:	'byteOffset'
					ifAbsent:
					[
						0.
					]
			)
			count:	count
			width:	aWidthInteger
			component:	aComponentSceneGltfRudesheim.

	places
		doWithIndex:
		[ :place :index |
			aValueArray
				replaceFrom:	place * aWidthInteger + 1
				to:	( place + 1 ) * aWidthInteger
				with:	replacements
				startingAt:	( index - 1 ) * aWidthInteger + 1.
		].
]

{ #category : 'accessing' }
DocumentSceneGltfRudesheim >> valuesOfAccessor: anInteger [
	|
		accessor
		component
		width
		values
		divisor
	|

	accessor :=
	(
		self
			list:	'accessors'
	)
		at:	anInteger + 1.

	component :=
		self
			componentOf:
			(
				accessor
					at:	'componentType'
			).

	width :=
		#( 1 2 3 4 16 )
			at:
			(
				#( 'SCALAR' 'VEC2' 'VEC3' 'VEC4' 'MAT4' )
					indexOf:
					(
						accessor
							at:	'type'
					)
			).

	values :=
		self
			denseValuesOf:	accessor
			width:	width
			component:	component.

	(
		accessor
			includesKey:	'sparse'
	)
		ifTrue:
		[
			self
				apply:
				(
					accessor
						at:	'sparse'
				)
				to:	values
				width:	width
				component:	component.
		].

	divisor := 1.

	(
		accessor
			at:	'normalized'
			ifAbsent:
			[
				false.
			]
	)
		ifTrue:
		[
			divisor := component divisor.
		].

	^ values
		collect:
		[ :each |
			each / divisor.
		].
]

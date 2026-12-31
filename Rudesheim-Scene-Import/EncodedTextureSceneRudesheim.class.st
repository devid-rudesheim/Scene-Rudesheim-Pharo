"
An image as it is stored in a file (PNG, JPEG, ...).
"
Class {
	#name : 'EncodedTextureSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'bytes',
		'isClamped',
		'isMipmapped',
		'texture'
	],
	#category : 'Rudesheim-Scene-Import-Source',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Source'
}

{ #category : 'defaults' }
EncodedTextureSceneRudesheim >> defaultBytes [
	^ ByteArray new.
]

{ #category : 'accessing' }
EncodedTextureSceneRudesheim >> bytes [
	^ bytes
		ifNil:
		[
			bytes := self defaultBytes.
		].
]

{ #category : 'accessing' }
EncodedTextureSceneRudesheim >> bytes: aByteArray [
	bytes := aByteArray.
]

{ #category : 'defaults' }
EncodedTextureSceneRudesheim >> defaultIsClamped [
	^ false.
]

{ #category : 'accessing' }
EncodedTextureSceneRudesheim >> isClamped [
	^ isClamped
		ifNil:
		[
			isClamped := self defaultIsClamped.
		].
]

{ #category : 'accessing' }
EncodedTextureSceneRudesheim >> isClamped: aBoolean [
	isClamped := aBoolean.
]

{ #category : 'defaults' }
EncodedTextureSceneRudesheim >> defaultIsMipmapped [
	^ true.
]

{ #category : 'accessing' }
EncodedTextureSceneRudesheim >> isMipmapped [
	^ isMipmapped
		ifNil:
		[
			isMipmapped := self defaultIsMipmapped.
		].
]

{ #category : 'accessing' }
EncodedTextureSceneRudesheim >> isMipmapped: aBoolean [
	isMipmapped := aBoolean.
]

{ #category : 'defaults' }
EncodedTextureSceneRudesheim >> defaultTexture [
	^ self decodedTexture.
]

{ #category : 'accessing' }
EncodedTextureSceneRudesheim >> texture [
	^ texture
		ifNil:
		[
			texture := self defaultTexture.
		].
]

{ #category : 'converting' }
EncodedTextureSceneRudesheim >> decodedTexture [
	|
		form
		pixels
		offset
	|

	form :=
	(
		ImageReadWriter
			formFromStream:	self bytes readStream
	)
		asFormOfDepth:	32.

	pixels :=
		ByteArray
			new:	form width * form height * 4.

	offset := 1.

	form bits
		do:
		[ :each |
			pixels
				at:	offset
				put:
				(
					(
						each
							bitShift:	-16
					)
						bitAnd:	255
				).

			pixels
				at:	offset + 1
				put:
				(
					(
						each
							bitShift:	-8
					)
						bitAnd:	255
				).

			pixels
				at:	offset + 2
				put:
				(
					each
						bitAnd:	255
				).

			pixels
				at:	offset + 3
				put:
				(
					each
						bitShift:	-24
				).

			offset := offset + 4.
		].

	^ Rudesheim Scene Texture new
		extent:	form extent;
		pixels:	pixels;
		isClamped:	self isClamped;
		isMipmapped:	self isMipmapped;
		yourself.
]

{ #category : 'converting' }
EncodedTextureSceneRudesheim >> asTextureSceneRudesheim [
	^ self texture.
]

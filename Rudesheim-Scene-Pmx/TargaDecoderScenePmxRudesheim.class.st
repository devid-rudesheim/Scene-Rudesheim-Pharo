"
True colour TGA, plain or run length encoded.
"
Class {
	#name : 'TargaDecoderScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TImageDecoderScenePmxRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TImageDecoderScenePmxRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'testing' }
TargaDecoderScenePmxRudesheim class >> accepts: aByteArray [
	"by the image type: TGA has no signature"
	^ #( 2 10 )
		includes:
		(
			aByteArray
				at:	3
		).
]

{ #category : 'decoding' }
TargaDecoderScenePmxRudesheim class >> expand: aByteStreamSceneRudesheim
size: aSizeInteger
pixelSize: aPixelSizeInteger [
	"run length packets"
	|
		raw
		filled
	|

	raw :=
		ByteArray
			new:	aSizeInteger.

	filled := 0.
	[
		filled < aSizeInteger.
	]
		whileTrue:
		[
			|
				packet
				end
			|

			packet :=
				self
					packetFrom:	aByteStreamSceneRudesheim
					pixelSize:	aPixelSizeInteger.

			end := filled + packet size.

			raw
				replaceFrom:	filled + 1
				to:	end
				with:	packet
				startingAt:	1.

			filled := end.
		].

	^ raw.
]

{ #category : 'decoding' }
TargaDecoderScenePmxRudesheim class >> rawPixels: aByteArray
size: aSizeInteger
pixelSize: aPixelSizeInteger [
	|
		stream
	|

	stream :=
		Rudesheim Scene ByteStream
			on:	aByteArray.

	stream
		skip:
			18 +
			(
				aByteArray
					at:	1
			).

	(
		aByteArray
			at:	3
	) = 2
		ifTrue:
		[
			^ stream
				next:	aSizeInteger.
		].

	^ self
		expand:	stream
		size:	aSizeInteger
		pixelSize:	aPixelSizeInteger.
]

{ #category : 'decoding' }
TargaDecoderScenePmxRudesheim class >> decode: aByteArray [
	|
		sceneNamespace
		stream
		width
		height
		pixelCount
		depth
		descriptor
		pixelSize
		raw
		pixels
	|

	(
		aByteArray
			at:	2
	) = 0
		ifFalse:
		[
			self
				error:	'colour mapped TGA'.
		].

	sceneNamespace := Rudesheim Scene.

	stream :=
		sceneNamespace ByteStream
			on:	aByteArray.

	stream
		skip:	12.

	width :=
		stream
			nextUnsigned:	2.

	height :=
		stream
			nextUnsigned:	2.

	depth :=
		stream
			nextUnsigned:	1.

	descriptor :=
		stream
			nextUnsigned:	1.

	(
		#( 24 32 )
			includes:	depth
	)
		ifFalse:
		[
			self
				error:	'unsupported TGA depth'.
		].

	pixelSize := depth // 8.
	pixelCount := width * height.

	raw :=
		self
			rawPixels:	aByteArray
			size:	pixelCount * pixelSize
			pixelSize:	pixelSize.

	pixels :=
		ByteArray
			new:	pixelCount * 4
			withAll:	255.

	0
		to:	pixelCount - 1
		do:
		[ :each |
			|
				source
				target
			|

			source := each * pixelSize.
			target := each * 4.

			self
				copyColour:	raw
				at:	source
				into:	pixels
				at:	target.

			4 = pixelSize
				ifTrue:
				[
					pixels
						at:	target + 4
						put:
						(
							raw
								at:	source + 4
						).
				].
		].

	"the top row comes first only when bit 5 is set"
	(
		descriptor
			anyMask:	32
	)
		ifFalse:
		[
			pixels :=
				self
					flip:	pixels
					width:	width
					height:	height.
		].

	^ sceneNamespace Texture
		pmxExtent:	width @ height
		pixels:	pixels.
]

{ #category : 'decoding' }
TargaDecoderScenePmxRudesheim class >> packetFrom: aByteStreamSceneRudesheim
pixelSize: aPixelSizeInteger [
	"the pixels of the next packet: as they are, or one of them repeated"
	|
		control
		count
		pixel
	|

	control :=
		aByteStreamSceneRudesheim
			nextUnsigned:	1.

	count :=
	(
		control
			bitAnd:	127
	) + 1.

	(
		control
			anyMask:	128
	)
		ifFalse:
		[
			^ aByteStreamSceneRudesheim
				next:	count * aPixelSizeInteger.
		].

	pixel :=
		aByteStreamSceneRudesheim
			next:	aPixelSizeInteger.

	^ ByteArray
		streamContents:
		[ :stream |
			count
				timesRepeat:
				[
					stream
						nextPutAll:	pixel.
				].
		].
]

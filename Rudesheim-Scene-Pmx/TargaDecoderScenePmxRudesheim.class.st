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
				control
				count
				chunk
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
				ifTrue:
				[
					chunk :=
						aByteStreamSceneRudesheim
							next:	aPixelSizeInteger.

					count
						timesRepeat:
						[
							raw
								replaceFrom:	filled + 1
								to:	filled + aPixelSizeInteger
								with:	chunk
								startingAt:	1.

							filled := filled + aPixelSizeInteger.
						].
				].

			(
				control
					anyMask:	128
			)
				ifFalse:
				[
					raw
						replaceFrom:	filled + 1
						to:	filled + ( count * aPixelSizeInteger )
						with:
						(
							aByteStreamSceneRudesheim
								next:	count * aPixelSizeInteger
						)
						startingAt:	1.

					filled := filled + ( count * aPixelSizeInteger ).
				].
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
		stream
		width
		height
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

	stream :=
		Rudesheim Scene ByteStream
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

	raw :=
		self
			rawPixels:	aByteArray
			size:	width * height * pixelSize
			pixelSize:	pixelSize.

	pixels :=
		ByteArray
			new:	width * height * 4
			withAll:	255.

	0
		to:	width * height - 1
		do:
		[ :each |
			|
				source
				target
			|

			source := each * pixelSize.
			target := each * 4.

			"blue, green, red in the file"
			pixels
				at:	target + 1
				put:
				(
					raw
						at:	source + 3
				).

			pixels
				at:	target + 2
				put:
				(
					raw
						at:	source + 2
				).

			pixels
				at:	target + 3
				put:
				(
					raw
						at:	source + 1
				).

			pixelSize = 4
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

	^ Rudesheim Scene Texture
		pmxExtent:	width @ height
		pixels:	pixels.
]

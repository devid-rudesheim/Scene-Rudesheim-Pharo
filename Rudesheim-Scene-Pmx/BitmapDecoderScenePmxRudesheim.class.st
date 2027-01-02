"
Uncompressed 8, 24 and 32 bit BMP.
"
Class {
	#name : 'BitmapDecoderScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TImageDecoderScenePmxRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TImageDecoderScenePmxRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'testing' }
BitmapDecoderScenePmxRudesheim class >> accepts: aByteArray [
	^ aByteArray
		beginsWith:	#[66 77].
]

{ #category : 'decoding' }
BitmapDecoderScenePmxRudesheim class >> decode: aByteArray [
	|
		stream
		offset
		headerSize
		width
		height
		depth
		stride
		palette
		pixels
		target
	|

	stream :=
		Rudesheim Scene ByteStream
			on:	aByteArray.

	stream
		skip:	10.

	offset :=
		stream
			nextUnsigned:	4.

	headerSize :=
		stream
			nextUnsigned:	4.

	width :=
		stream
			nextSigned:	4.

	height :=
		stream
			nextSigned:	4.

	stream
		skip:	2.

	depth :=
		stream
			nextUnsigned:	2.

	(
		stream
			nextUnsigned:	4
	) = 0
		ifFalse:
		[
			self
				error:	'compressed BMP'.
		].

	(
		#( 8 24 32 )
			includes:	depth
	)
		ifFalse:
		[
			self
				error:	'unsupported BMP depth'.
		].

	stride :=
	( width * depth + 31 ) // 32 * 4.

	palette := 14 + headerSize.

	pixels :=
		ByteArray
			new:	width * height abs * 4
			withAll:	255.

	target := 0.

	0
		to:	height abs - 1
		do:
		[ :row |
			0
				to:	width - 1
				do:
				[ :column |
					|
						source
					|

					source := offset + ( row * stride ) + ( column * depth // 8 ).

					depth = 8
						ifTrue:
						[
							source :=
								palette +
								(
									(
										aByteArray
											at:	source + 1
									) * 4
								).
						].

					"blue, green, red in the file"
					pixels
						at:	target + 1
						put:
						(
							aByteArray
								at:	source + 3
						).

					pixels
						at:	target + 2
						put:
						(
							aByteArray
								at:	source + 2
						).

					pixels
						at:	target + 3
						put:
						(
							aByteArray
								at:	source + 1
						).

					target := target + 4.
				].
		].

	"a positive height stores the bottom row first"
	height > 0
		ifTrue:
		[
			pixels :=
				self
					flip:	pixels
					width:	width
					height:	height.
		].

	^ Rudesheim Scene Texture
		pmxExtent:	width @ height abs
		pixels:	pixels.
]

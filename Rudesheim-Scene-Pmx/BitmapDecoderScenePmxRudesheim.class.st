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
		sceneNamespace
		stream
		offset
		width
		height
		rows
		depth
		stride
		palette
		pixels
		target
	|

	sceneNamespace := Rudesheim Scene.

	stream :=
		sceneNamespace ByteStream
			on:	aByteArray.

	stream
		skip:	10.

	offset :=
		stream
			nextUnsigned:	4.

	"the palette follows the file header and the picture header"
	palette :=
		14 +
		(
			stream
				nextUnsigned:	4
		).

	width :=
		stream
			nextSigned:	4.

	height :=
		stream
			nextSigned:	4.

	rows := height abs.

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

	pixels :=
		ByteArray
			new:	width * rows * 4
			withAll:	255.

	target := 0.

	0
		to:	rows - 1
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

					8 = depth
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

					self
						copyColour:	aByteArray
						at:	source
						into:	pixels
						at:	target.

					target := target + 4.
				].
		].

	"a positive height stores the bottom row first"
	0 < height
		ifTrue:
		[
			pixels :=
				self
					flip:	pixels
					width:	width
					height:	rows.
		].

	^ sceneNamespace Texture
		pmxExtent:	width @ rows
		pixels:	pixels.
]

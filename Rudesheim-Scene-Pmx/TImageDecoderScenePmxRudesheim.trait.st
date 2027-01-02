"
What the decoders of the picture formats of PMX share. Each answers accepts: and decode:.
"
Trait {
	#name : 'TImageDecoderScenePmxRudesheim',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'decoding' }
TImageDecoderScenePmxRudesheim classSide >> accepts: aByteArray [
	^ self explicitRequirement.
]

{ #category : 'decoding' }
TImageDecoderScenePmxRudesheim classSide >> decode: aByteArray [
	^ self explicitRequirement.
]

{ #category : 'decoding' }
TImageDecoderScenePmxRudesheim classSide >> flip: aByteArray
width: aWidthInteger
height: aHeightInteger [
	"rows of RGBA8, turned upside down"
	|
		stride
		last
		flipped
	|

	stride := aWidthInteger * 4.
	last := aHeightInteger - 1.

	flipped :=
		ByteArray
			new:	aByteArray size.

	0
		to:	last
		do:
		[ :each |
			flipped
				replaceFrom:	each * stride + 1
				to:	( each + 1 ) * stride
				with:	aByteArray
				startingAt:	( last - each ) * stride + 1.
		].

	^ flipped.
]

{ #category : 'decoding' }
TImageDecoderScenePmxRudesheim classSide >> read: aByteArray
at: anOffsetInteger [
	"red, green, blue of a colour that the file holds as blue, green, red"
	^
	{
		aByteArray
			at:	anOffsetInteger + 3.
		aByteArray
			at:	anOffsetInteger + 2.
		aByteArray
			at:	anOffsetInteger + 1
	}.
]

{ #category : 'decoding' }
TImageDecoderScenePmxRudesheim classSide >> write: aColourArray
to: aByteArray
at: anOffsetInteger [
	aByteArray
		replaceFrom:	anOffsetInteger + 1
		to:	anOffsetInteger + 3
		with:	aColourArray
		startingAt:	1.
]

{ #category : 'decoding' }
TImageDecoderScenePmxRudesheim classSide >> readFrom: aSourceByteArray
at: aSourceInteger
into: aTargetByteArray
at: aTargetInteger [
	self
		write:
		(
			self
				read:	aSourceByteArray
				at:	aSourceInteger
		)
		to:	aTargetByteArray
		at:	aTargetInteger.
]

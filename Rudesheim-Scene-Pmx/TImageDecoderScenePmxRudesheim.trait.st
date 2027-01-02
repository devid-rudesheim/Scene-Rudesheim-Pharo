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
TImageDecoderScenePmxRudesheim classSide >> copyColour: aSourceByteArray
at: aSourceInteger
into: aTargetByteArray
at: aTargetInteger [
	"blue, green, red in the file, from an offset into the red, green, blue of a pixel"
	aTargetByteArray
		at:	aTargetInteger + 1
		put:
		(
			aSourceByteArray
				at:	aSourceInteger + 3
		).

	aTargetByteArray
		at:	aTargetInteger + 2
		put:
		(
			aSourceByteArray
				at:	aSourceInteger + 2
		).

	aTargetByteArray
		at:	aTargetInteger + 3
		put:
		(
			aSourceByteArray
				at:	aSourceInteger + 1
		).
]

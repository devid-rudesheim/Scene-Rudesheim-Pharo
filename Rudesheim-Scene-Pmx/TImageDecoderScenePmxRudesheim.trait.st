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
		flipped
	|

	stride := aWidthInteger * 4.

	flipped :=
		ByteArray
			new:	aByteArray size.

	0
		to:	aHeightInteger - 1
		do:
		[ :each |
			flipped
				replaceFrom:	each * stride + 1
				to:	( each + 1 ) * stride
				with:	aByteArray
				startingAt:	( aHeightInteger - 1 - each ) * stride + 1.
		].

	^ flipped.
]

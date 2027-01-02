Extension { #name : 'TextureSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
TextureSceneRudesheim class >> fromPmxImage: aByteArray [
	"BMP and TGA"
	|
		pmxClass
	|

	pmxClass := Rudesheim Scene PMX.

	^
	(
		{
			pmxClass BitmapDecoder.
			pmxClass TargaDecoder
		}
			detect:
			[ :each |
				each
					accepts:	aByteArray.
			]
			ifNone:
			[
				self
					error:	'only BMP and TGA pictures are supported for PMX'.
			]
	)
		decode:	aByteArray.
]

{ #category : '*Rudesheim-Scene-Pmx' }
TextureSceneRudesheim class >> pmxExtent: anExtentPoint
pixels: aByteArray [
	^ self new
		setPmxExtent:	anExtentPoint
		pixels:	aByteArray;
		yourself.
]

{ #category : '*Rudesheim-Scene-Pmx' }
TextureSceneRudesheim >> setPmxExtent: anExtentPoint
pixels: aByteArray [
	extent := anExtentPoint.
	pixels := aByteArray.
	"narrow pictures are toon ramps"
	isClamped := anExtentPoint x <= 32.
]

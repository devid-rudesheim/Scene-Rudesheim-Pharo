Extension { #name : 'AffineSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
AffineSceneRudesheim class >> fromPmxHead: aHeadArray [
	"the translation of a bone head, in file coordinates"
	^ self
		rows:
		{
			1.
			0.
			0.
			aHeadArray first.
			0.
			1.
			0.
			aHeadArray second.
			0.
			0.
			1.
			aHeadArray third
		}.
]

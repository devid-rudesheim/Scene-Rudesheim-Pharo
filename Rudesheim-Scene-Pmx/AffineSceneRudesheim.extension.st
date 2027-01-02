Extension { #name : 'AffineSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
AffineSceneRudesheim class >> fromPmxHead: aHeadArray [
	"the head was mirrored by the reader of the viewer"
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
			aHeadArray third negated
		}.
]

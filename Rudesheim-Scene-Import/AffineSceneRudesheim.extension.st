Extension { #name : 'AffineSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
AffineSceneRudesheim class >> translation: aTranslationArray
rotation: aRotationQuaternionSceneRudesheim
scaling: aScalingArray [
	"scaled first, then turned, then moved"
	^
	(
		aRotationQuaternionSceneRudesheim
			asAffineWithTranslation:	aTranslationArray
	)
		composedWith:
		(
			self
				scaleX:	aScalingArray first
				y:	aScalingArray second
				z:	aScalingArray third
		).
]

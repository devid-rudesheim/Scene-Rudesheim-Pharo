Extension { #name : 'TextureSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
TextureSceneRudesheim class >> fromPmxTexture: aMikuSurfTexture [
	^ self new
		setFromPmxTexture:	aMikuSurfTexture;
		yourself.
]

{ #category : '*Rudesheim-Scene-Pmx' }
TextureSceneRudesheim >> setFromPmxTexture: aMikuSurfTexture [
	extent := aMikuSurfTexture width @ aMikuSurfTexture height.
	pixels := aMikuSurfTexture pixels.
	isClamped := aMikuSurfTexture width <= 32.
]

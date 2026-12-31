Extension { #name : 'TextureSceneRudesheim' }

{ #category : '*Rudesheim-ScenePmx' }
TextureSceneRudesheim class >> fromPmxTexture: aMikuSurfTexture [
	^ self new
		setFromPmxTexture:	aMikuSurfTexture;
		yourself.
]

{ #category : '*Rudesheim-ScenePmx' }
TextureSceneRudesheim >> setFromPmxTexture: aMikuSurfTexture [
	extent := aMikuSurfTexture width @ aMikuSurfTexture height.
	pixels := aMikuSurfTexture pixels.
	isClamped := aMikuSurfTexture width <= 32.
]

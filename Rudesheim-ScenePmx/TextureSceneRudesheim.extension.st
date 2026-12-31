Extension { #name : 'TextureSceneRudesheim' }

{ #category : '*Rudesheim-ScenePmx' }
TextureSceneRudesheim class >> fromPmxTexture: aMikuSurfTexture [
	^ self new
		initializeFromPmxTexture:	aMikuSurfTexture;
		yourself.
]

{ #category : '*Rudesheim-ScenePmx' }
TextureSceneRudesheim >> initializeFromPmxTexture: aMikuSurfTexture [
	self
		extent:	aMikuSurfTexture width @ aMikuSurfTexture height;
		pixels:	aMikuSurfTexture pixels;
		isClamped:	aMikuSurfTexture width <= 32.
]

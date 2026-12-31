Extension { #name : 'TextureSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
TextureSceneRudesheim class >> fromEncodedTexture: anEncodedTextureSceneRudesheim [
	^ self new
		setFromEncodedTexture:	anEncodedTextureSceneRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Import' }
TextureSceneRudesheim >> setFromEncodedTexture: anEncodedTextureSceneRudesheim [
	|
		form
	|

	form :=
	(
		ImageReadWriter
			formFromStream:	anEncodedTextureSceneRudesheim bytes readStream
	)
		asFormOfDepth:	32.

	extent := form extent.

	pixels :=
		anEncodedTextureSceneRudesheim
			rgbaOf:	form.

	isClamped := anEncodedTextureSceneRudesheim isClamped.
	isMipmapped := anEncodedTextureSceneRudesheim isMipmapped.
]

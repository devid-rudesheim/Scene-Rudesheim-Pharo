Extension { #name : 'TextureSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
TextureSceneRudesheim class >> fromEncodedTexture: anEncodedTextureSceneRudesheim [
	^ self new
		initializeFromEncodedTexture:	anEncodedTextureSceneRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Import' }
TextureSceneRudesheim >> initializeFromEncodedTexture: anEncodedTextureSceneRudesheim [
	|
		form
	|

	form :=
	(
		ImageReadWriter
			formFromStream:	anEncodedTextureSceneRudesheim bytes readStream
	)
		asFormOfDepth:	32.

	self
		extent:	form extent;
		pixels:
		(
			anEncodedTextureSceneRudesheim
				rgbaOf:	form
		);
		isClamped:	anEncodedTextureSceneRudesheim isClamped;
		isMipmapped:	anEncodedTextureSceneRudesheim isMipmapped.
]

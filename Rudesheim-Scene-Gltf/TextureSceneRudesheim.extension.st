Extension { #name : 'TextureSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Gltf' }
TextureSceneRudesheim class >> extent: anExtentPoint
pixels: aByteArray
isClamped: aClampBoolean
isMipmapped: aMipmapBoolean [
	^ self new
		setExtent:	anExtentPoint
		pixels:	aByteArray
		isClamped:	aClampBoolean
		isMipmapped:	aMipmapBoolean;
		yourself.
]

{ #category : '*Rudesheim-Scene-Gltf' }
TextureSceneRudesheim >> setExtent: anExtentPoint
pixels: aByteArray
isClamped: aClampBoolean
isMipmapped: aMipmapBoolean [
	extent := anExtentPoint.
	pixels := aByteArray.
	isClamped := aClampBoolean.
	isMipmapped := aMipmapBoolean.
]

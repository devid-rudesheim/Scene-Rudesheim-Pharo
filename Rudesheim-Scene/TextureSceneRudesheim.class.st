"
RGBA8 pixels, top row first.
"
Class {
	#name : 'TextureSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'extent',
		'pixels',
		'isClamped',
		'isMipmapped',
		'contentHash'
	],
	#category : 'Rudesheim-Scene-Assets',
	#package : 'Rudesheim-Scene',
	#tag : 'Assets'
}

{ #category : 'defaults' }
TextureSceneRudesheim >> defaultExtent [
	^ 0 @ 0.
]

{ #category : 'accessing' }
TextureSceneRudesheim >> extent [
	^ extent
		ifNil:
		[
			extent := self defaultExtent.
		].
]

{ #category : 'accessing' }
TextureSceneRudesheim >> extent: aPoint [
	extent := aPoint.
]

{ #category : 'defaults' }
TextureSceneRudesheim >> defaultPixels [
	^ ByteArray new.
]

{ #category : 'accessing' }
TextureSceneRudesheim >> pixels [
	^ pixels
		ifNil:
		[
			pixels := self defaultPixels.
		].
]

{ #category : 'accessing' }
TextureSceneRudesheim >> pixels: aByteArray [
	pixels := aByteArray.
]

{ #category : 'defaults' }
TextureSceneRudesheim >> defaultIsClamped [
	^ false.
]

{ #category : 'accessing' }
TextureSceneRudesheim >> isClamped [
	^ isClamped
		ifNil:
		[
			isClamped := self defaultIsClamped.
		].
]

{ #category : 'accessing' }
TextureSceneRudesheim >> isClamped: aBoolean [
	isClamped := aBoolean.
]

{ #category : 'defaults' }
TextureSceneRudesheim >> defaultIsMipmapped [
	^ true.
]

{ #category : 'accessing' }
TextureSceneRudesheim >> isMipmapped [
	^ isMipmapped
		ifNil:
		[
			isMipmapped := self defaultIsMipmapped.
		].
]

{ #category : 'accessing' }
TextureSceneRudesheim >> isMipmapped: aBoolean [
	isMipmapped := aBoolean.
]

{ #category : 'defaults' }
TextureSceneRudesheim >> defaultContentHash [
	^
	(
		SHA256
			hashMessage:	self pixels
	) hex.
]

{ #category : 'accessing' }
TextureSceneRudesheim >> contentHash [
	^ contentHash
		ifNil:
		[
			contentHash := self defaultContentHash.
		].
]

{ #category : 'accessing' }
TextureSceneRudesheim >> contentHash: aString [
	contentHash := aString.
]

{ #category : 'converting' }
TextureSceneRudesheim >> asTextureSceneRudesheim [
	^ self.
]

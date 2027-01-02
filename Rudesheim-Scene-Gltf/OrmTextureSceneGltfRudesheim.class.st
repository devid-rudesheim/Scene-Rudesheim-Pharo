"
The occlusion and the metallic roughness pictures of a glTF material as one picture: red occlusion, green
roughness, blue metallic. Either may be absent.
"
Class {
	#name : 'OrmTextureSceneGltfRudesheim',
	#superclass : 'Object',
	#instVars : [
		'occlusions',
		'metallicRoughnesses'
	],
	#category : 'Rudesheim-Scene-Gltf-Reading',
	#package : 'Rudesheim-Scene-Gltf',
	#tag : 'Reading'
}

{ #category : 'defaults' }
OrmTextureSceneGltfRudesheim >> defaultOcclusions [
	^ #(  ).
]

{ #category : 'accessing' }
OrmTextureSceneGltfRudesheim >> occlusions [
	^ occlusions
		ifNil:
		[
			occlusions := self defaultOcclusions.
		].
]

{ #category : 'defaults' }
OrmTextureSceneGltfRudesheim >> defaultMetallicRoughnesses [
	^ #(  ).
]

{ #category : 'accessing' }
OrmTextureSceneGltfRudesheim >> metallicRoughnesses [
	^ metallicRoughnesses
		ifNil:
		[
			metallicRoughnesses := self defaultMetallicRoughnesses.
		].
]

{ #category : 'instance creation' }
OrmTextureSceneGltfRudesheim class >> occlusions: anOcclusionArray
metallicRoughnesses: aMetallicRoughnessArray [
	^ self new
		setOcclusions:	anOcclusionArray
		metallicRoughnesses:	aMetallicRoughnessArray;
		yourself.
]

{ #category : 'initialization' }
OrmTextureSceneGltfRudesheim >> setOcclusions: anOcclusionArray
metallicRoughnesses: aMetallicRoughnessArray [
	occlusions := anOcclusionArray.
	metallicRoughnesses := aMetallicRoughnessArray.
]

{ #category : 'converting' }
OrmTextureSceneGltfRudesheim >> asTextureSceneRudesheim [
	"red from the occlusion picture, green and blue from the other one; white where there is no picture,
	so that the factors of the material count alone. The size is that of the first picture there is"
	|
		occlusionTextures
		surfaceTextures
		frame
		composed
		pixels
	|

	occlusionTextures :=
		self occlusions
			collect:
			[ :each |
				each asTextureSceneRudesheim.
			].

	surfaceTextures :=
		self metallicRoughnesses
			collect:
			[ :each |
				each asTextureSceneRudesheim.
			].

	frame := ( surfaceTextures , occlusionTextures ) first.

	pixels :=
		ByteArray
			new:	frame pixels size
			withAll:	255.

	occlusionTextures
		do:
		[ :each |
			self
				copyChannels:	#( 1 )
				of:	each
				into:	pixels
				extent:	frame extent.
		].

	surfaceTextures
		do:
		[ :each |
			self
				copyChannels:	#( 2 3 )
				of:	each
				into:	pixels
				extent:	frame extent.
		].

	composed :=
		Rudesheim Scene Texture
			extent:	frame extent
			pixels:	pixels
			isClamped:	frame isClamped
			isMipmapped:	frame isMipmapped.

	^ composed.
]

{ #category : 'converting' }
OrmTextureSceneGltfRudesheim >> copyChannels: aChannelArray
of: aTextureSceneRudesheim
into: aByteArray
extent: anExtentPoint [
	"nearest pixel where the sizes differ"
	|
		source
		extent
	|

	source := aTextureSceneRudesheim pixels.
	extent := aTextureSceneRudesheim extent.

	0
		to:	anExtentPoint y - 1
		do:
		[ :y |
			0
				to:	anExtentPoint x - 1
				do:
				[ :x |
					|
						from
						to
					|

					from :=
					( ( y * extent y // anExtentPoint y * extent x + ( x * extent x // anExtentPoint x ) ) ) * 4.

					to :=
					( ( y * anExtentPoint x + x ) ) * 4.

					aChannelArray
						do:
						[ :channel |
							aByteArray
								at:	to + channel
								put:
								(
									source
										at:	from + channel
								).
						].
				].
		].
]

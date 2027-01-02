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
		extent
		pixels
	|

	occlusionTextures :=
		self occlusions
			collect:	#asTextureSceneRudesheim.

	surfaceTextures :=
		self metallicRoughnesses
			collect:	#asTextureSceneRudesheim.

	frame := ( surfaceTextures , occlusionTextures ) first.
	extent := frame extent.

	pixels :=
		ByteArray
			new:	frame pixels size
			withAll:	255.

	{
		{
			occlusionTextures.
			#( 1 )
		}.
		{
			surfaceTextures.
			#( 2 3 )
		}
	}
		do:
		[ :each |
			self
				write:	each first
				to:	pixels
				extent:	extent
				channels:	each last.
		].

	^ Rudesheim Scene Texture
		extent:	extent
		pixels:	pixels
		isClamped:	frame isClamped
		isMipmapped:	frame isMipmapped.
]

{ #category : 'converting' }
OrmTextureSceneGltfRudesheim >> write: aTextureArray
to: aByteArray
extent: anExtentPoint
channels: aChannelArray [
	"nearest pixel where the sizes differ"
	|
		width
		height
	|

	width := anExtentPoint x.
	height := anExtentPoint y.

	aTextureArray
		do:
		[ :each |
			|
				source
				sourceWidth
				sourceHeight
			|

			source := each pixels.
			sourceWidth := each extent x.
			sourceHeight := each extent y.

			0
				to:	height - 1
				do:
				[ :y |
					|
						sourceRow
						row
					|

					sourceRow := y * sourceHeight // height * sourceWidth.
					row := y * width.

					0
						to:	width - 1
						do:
						[ :x |
							|
								from
								to
							|

							from :=
							( ( sourceRow + ( x * sourceWidth // width ) ) ) * 4.

							to :=
							( ( row + x ) ) * 4.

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
		].
]

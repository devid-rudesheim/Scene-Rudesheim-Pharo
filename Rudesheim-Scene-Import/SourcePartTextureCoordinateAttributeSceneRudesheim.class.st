Class {
	#name : 'SourcePartTextureCoordinateAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Import-Attributes',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Attributes'
}

{ #category : 'reading' }
SourcePartTextureCoordinateAttributeSceneRudesheim class >> read: aSourcePartSceneRudesheim [
	^ aSourcePartSceneRudesheim textureCoordinates.
]

{ #category : 'writing' }
SourcePartTextureCoordinateAttributeSceneRudesheim class >> write: aByteArray
to: aSourcePartSceneRudesheim [
	"a mesh without texture coordinates gets zeros; the positions have to be written before"
	aByteArray isEmpty
		ifTrue:
		[
			aSourcePartSceneRudesheim
				textureCoordinates:
				(
					ByteArray
						new:	aSourcePartSceneRudesheim vertexCount * 8
				).

			^ self.
		].

	aSourcePartSceneRudesheim
		textureCoordinates:	aByteArray.
]

{ #category : 'converting' }
SourcePartTextureCoordinateAttributeSceneRudesheim class >> convertedBy: aGeometryConverterSceneRudesheim [
	^ aGeometryConverterSceneRudesheim
		attributeOf:	Rudesheim Scene Attribute TextureCoordinate.
]

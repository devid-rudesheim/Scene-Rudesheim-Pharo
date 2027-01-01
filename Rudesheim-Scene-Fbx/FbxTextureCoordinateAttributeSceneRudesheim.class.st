"
The texture coordinates of an FBX mesh.
"
Class {
	#name : 'FbxTextureCoordinateAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TFbxAttributeSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TFbxAttributeSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-Attributes',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Attributes'
}

{ #category : 'accessing' }
FbxTextureCoordinateAttributeSceneRudesheim class >> key [
	^ 'LayerElementUV'.
]

{ #category : 'accessing' }
FbxTextureCoordinateAttributeSceneRudesheim class >> indexKey [
	^ 'UVIndex'.
]

{ #category : 'accessing' }
FbxTextureCoordinateAttributeSceneRudesheim class >> size [
	^ 2.
]

{ #category : 'accessing' }
FbxTextureCoordinateAttributeSceneRudesheim class >> valuesIn: aMeshSceneFbxRudesheim [
	^ aMeshSceneFbxRudesheim textureCoordinates.
]

{ #category : 'accessing' }
FbxTextureCoordinateAttributeSceneRudesheim class >> numberOf: anArray [
	^ anArray third.
]

{ #category : 'reading' }
FbxTextureCoordinateAttributeSceneRudesheim class >> adjusted: anArray [
	"FBX counts v from the bottom of the picture"
	^
	{
		anArray first.
		( 1 - anArray second )
	}.
]

"
The normals of an FBX mesh.
"
Class {
	#name : 'FbxNormalAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TFbxAttributeSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TFbxAttributeSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-Attributes',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Attributes'
}

{ #category : 'accessing' }
FbxNormalAttributeSceneRudesheim class >> key [
	^ 'LayerElementNormal'.
]

{ #category : 'accessing' }
FbxNormalAttributeSceneRudesheim class >> indexKey [
	^ 'NormalsIndex'.
]

{ #category : 'accessing' }
FbxNormalAttributeSceneRudesheim class >> valuesIn: aMeshSceneFbxRudesheim [
	^ aMeshSceneFbxRudesheim normals.
]

{ #category : 'accessing' }
FbxNormalAttributeSceneRudesheim class >> numberOf: anArray [
	^ anArray second.
]

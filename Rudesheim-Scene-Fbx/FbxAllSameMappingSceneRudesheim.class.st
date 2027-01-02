"
One value for the whole mesh.
"
Class {
	#name : 'FbxAllSameMappingSceneRudesheim',
	#superclass : 'FbxMappingSceneRudesheim',
	#category : 'Rudesheim-Scene-Fbx-LayerElement',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'LayerElement'
}

{ #category : 'accessing' }
FbxAllSameMappingSceneRudesheim class >> key [
	^ 'AllSame'.
]

{ #category : 'reading' }
FbxAllSameMappingSceneRudesheim class >> polygonNumbers: aNumberArray
count: aPolygonCountInteger [
	^ Array
		new:	aPolygonCountInteger
		withAll:	aNumberArray first.
]

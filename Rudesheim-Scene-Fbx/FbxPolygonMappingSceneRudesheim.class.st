"
One value for each polygon.
"
Class {
	#name : 'FbxPolygonMappingSceneRudesheim',
	#superclass : 'FbxMappingSceneRudesheim',
	#category : 'Rudesheim-Scene-Fbx-LayerElement',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'LayerElement'
}

{ #category : 'accessing' }
FbxPolygonMappingSceneRudesheim class >> key [
	^ 'ByPolygon'.
]

{ #category : 'reading' }
FbxPolygonMappingSceneRudesheim class >> polygonNumbers: aNumberArray
count: aPolygonCountInteger [
	^ aNumberArray.
]

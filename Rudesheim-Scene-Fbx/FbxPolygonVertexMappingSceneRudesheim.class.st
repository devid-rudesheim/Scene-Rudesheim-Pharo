"
One value for each corner of every polygon.
"
Class {
	#name : 'FbxPolygonVertexMappingSceneRudesheim',
	#superclass : 'FbxMappingSceneRudesheim',
	#category : 'Rudesheim-Scene-Fbx-LayerElement',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'LayerElement'
}

{ #category : 'accessing' }
FbxPolygonVertexMappingSceneRudesheim class >> key [
	^ 'ByPolygonVertex'.
]

{ #category : 'reading' }
FbxPolygonVertexMappingSceneRudesheim class >> cornerNumbersIn: anElementNodeSceneFbxRudesheim
reference: aReferenceSceneRudesheim
indexKey: anIndexKeyString
count: aCornerCountInteger [
	^ aReferenceSceneRudesheim Fbx
		numbersIn:	anElementNodeSceneFbxRudesheim
		at:	anIndexKeyString
		count:	aCornerCountInteger.
]

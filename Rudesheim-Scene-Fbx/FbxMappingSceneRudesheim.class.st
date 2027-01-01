"
How FBX names a mapping, and what can be read by it.
"
Class {
	#name : 'FbxMappingSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-LayerElement',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'LayerElement'
}

{ #category : 'accessing' }
FbxMappingSceneRudesheim class >> recordName [
	^ 'MappingInformationType'.
]

{ #category : 'accessing' }
FbxMappingSceneRudesheim class >> key [
	^ self subclassResponsibility.
]

{ #category : 'reading' }
FbxMappingSceneRudesheim class >> cornerNumbersIn: anElementNodeSceneFbxRudesheim
reference: aReferenceSceneRudesheim
indexKey: anIndexKeyString
count: aCornerCountInteger [
	"for each corner the number of its value in the layer element"
	^ self
		error:	self key , ' is not supported for vertex attributes'.
]

{ #category : 'reading' }
FbxMappingSceneRudesheim class >> polygonNumbers: aNumberArray
count: aPolygonCountInteger [
	"for each polygon its number"
	^ self
		error:	self key , ' is not supported for polygons'.
]

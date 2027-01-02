"
What one value of a layer element belongs to, independent of any format.
"
Class {
	#name : 'MappingSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Import-LayerElement',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'LayerElement'
}

{ #category : 'namespace' }
MappingSceneRudesheim class >> PolygonVertex [
	^ PolygonVertexMappingSceneRudesheim.
]

{ #category : 'namespace' }
MappingSceneRudesheim class >> Polygon [
	^ PolygonMappingSceneRudesheim.
]

{ #category : 'namespace' }
MappingSceneRudesheim class >> AllSame [
	^ AllSameMappingSceneRudesheim.
]

{ #category : 'accessing' }
MappingSceneRudesheim class >> all [
	^
	{
		self PolygonVertex.
		self Polygon.
		self AllSame
	}.
]

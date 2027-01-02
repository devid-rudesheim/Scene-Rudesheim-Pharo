"
Positions are the vertices of the mesh; the corners name them directly.
"
Class {
	#name : 'FbxPositionAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TFbxAttributeSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TFbxAttributeSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-Attributes',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
FbxPositionAttributeSceneRudesheim class >> numbersIn: aMeshSceneFbxRudesheim [
	"a negative index ends a polygon"
	^ aMeshSceneFbxRudesheim vertexIndices
		collect:
		[ :each |
			each
				max:	each bitInvert.
		].
]

{ #category : 'accessing' }
FbxPositionAttributeSceneRudesheim class >> valuesIn: aMeshSceneFbxRudesheim [
	^ aMeshSceneFbxRudesheim positions.
]

{ #category : 'accessing' }
FbxPositionAttributeSceneRudesheim class >> numberOf: anArray [
	^ anArray first.
]

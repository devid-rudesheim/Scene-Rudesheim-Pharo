"
How FBX names a reference, and how the numbers of the values are found.
"
Class {
	#name : 'FbxReferenceSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-LayerElement',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'LayerElement'
}

{ #category : 'accessing' }
FbxReferenceSceneRudesheim class >> recordName [
	^ 'ReferenceInformationType'.
]

{ #category : 'accessing' }
FbxReferenceSceneRudesheim class >> key [
	^ self subclassResponsibility.
]

{ #category : 'reading' }
FbxReferenceSceneRudesheim class >> numbersIn: anElementNodeSceneFbxRudesheim
at: anIndexKeyString
count: aCornerCountInteger [
	^ self subclassResponsibility.
]

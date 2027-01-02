"
An index array gives the number of the value.
"
Class {
	#name : 'FbxIndexToDirectReferenceSceneRudesheim',
	#superclass : 'FbxReferenceSceneRudesheim',
	#category : 'Rudesheim-Scene-Fbx-LayerElement',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'LayerElement'
}

{ #category : 'accessing' }
FbxIndexToDirectReferenceSceneRudesheim class >> key [
	^ 'IndexToDirect'.
]

{ #category : 'reading' }
FbxIndexToDirectReferenceSceneRudesheim class >> numbersIn: anElementNodeSceneFbxRudesheim
at: anIndexKeyString
count: aCornerCountInteger [
	^ anElementNodeSceneFbxRudesheim
		valueOf:	anIndexKeyString.
]

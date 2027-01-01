"
The values are in the order of the corners.
"
Class {
	#name : 'FbxDirectReferenceSceneRudesheim',
	#superclass : 'FbxReferenceSceneRudesheim',
	#category : 'Rudesheim-Scene-Fbx-LayerElement',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'LayerElement'
}

{ #category : 'accessing' }
FbxDirectReferenceSceneRudesheim class >> key [
	^ 'Direct'.
]

{ #category : 'reading' }
FbxDirectReferenceSceneRudesheim class >> numbersIn: anElementNodeSceneFbxRudesheim
at: anIndexKeyString
count: aCornerCountInteger [
	^
	(
		0
			to:	aCornerCountInteger - 1
	) asArray.
]

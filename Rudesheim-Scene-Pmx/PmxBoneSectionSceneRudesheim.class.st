"
The bones.
"
Class {
	#name : 'PmxBoneSectionSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TReadWriteSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TReadWriteSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
PmxBoneSectionSceneRudesheim class >> read: aDocumentScenePmxRudesheim [
	|
		boneClass
	|

	boneClass := Rudesheim Scene PMX Bone.

	^ aDocumentScenePmxRudesheim
		nextCounted:
		[ :each |
			boneClass
				readFrom:	aDocumentScenePmxRudesheim.
		].
]

{ #category : 'writing' }
PmxBoneSectionSceneRudesheim class >> write: aBoneArray
to: aTargetDocumentScenePmxRudesheim [
	aTargetDocumentScenePmxRudesheim
		bones:	aBoneArray.
]

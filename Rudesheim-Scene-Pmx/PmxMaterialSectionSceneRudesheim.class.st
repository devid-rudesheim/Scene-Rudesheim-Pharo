"
The materials, each with the range of the indices it covers.
"
Class {
	#name : 'PmxMaterialSectionSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TReadWriteSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TReadWriteSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
PmxMaterialSectionSceneRudesheim class >> read: aDocumentScenePmxRudesheim [
	|
		start
		materialClass
	|

	materialClass := Rudesheim Scene Material.
	start := 0.

	^ aDocumentScenePmxRudesheim
		nextCounted:
		[ :each |
			|
				material
			|

			material :=
				materialClass
					fromPmxDocument:	aDocumentScenePmxRudesheim
					indexStart:	start.

			start := start + material indexCount.
			material.
		].
]

{ #category : 'writing' }
PmxMaterialSectionSceneRudesheim class >> write: aMaterialArray
to: aTargetDocumentScenePmxRudesheim [
	aTargetDocumentScenePmxRudesheim
		materials:	aMaterialArray.
]

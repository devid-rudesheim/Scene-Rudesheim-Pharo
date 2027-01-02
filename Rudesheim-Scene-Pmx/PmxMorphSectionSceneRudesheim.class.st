"
Group morphs become the vertex moves they drive; morphs that move nothing are left out.
"
Class {
	#name : 'PmxMorphSectionSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TReadWriteSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TReadWriteSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
PmxMorphSectionSceneRudesheim class >> read: aDocumentScenePmxRudesheim [
	|
		morphClass
		read
	|

	morphClass := Rudesheim Scene PMX Morph.

	read :=
		aDocumentScenePmxRudesheim
			nextCounted:
			[ :each |
				morphClass
					readFrom:	aDocumentScenePmxRudesheim.
			].

	^
	(
		read
			collect:
			[ :each |
				each
					expandedAmong:	read.
			]
	)
		reject:
		[ :each |
			each offsets isEmpty.
		].
]

{ #category : 'writing' }
PmxMorphSectionSceneRudesheim class >> write: aMorphArray
to: aTargetDocumentScenePmxRudesheim [
	aTargetDocumentScenePmxRudesheim
		morphs:	aMorphArray.
]

"
Drives another morph.
"
Class {
	#name : 'GroupElementScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TReadWriteSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TReadWriteSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
GroupElementScenePmxRudesheim class >> read: aDocumentScenePmxRudesheim [
	^
	{
		aDocumentScenePmxRudesheim nextMorphIndex.
		aDocumentScenePmxRudesheim nextFloat
	}.
]

{ #category : 'writing' }
GroupElementScenePmxRudesheim class >> write: anEntryArray
to: aMorphScenePmxRudesheim [
	aMorphScenePmxRudesheim groupEntries
		add:	anEntryArray.
]

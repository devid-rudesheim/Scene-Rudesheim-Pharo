"
Drives another morph.
"
Class {
	#name : 'GroupElementScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
GroupElementScenePmxRudesheim class >> readInto: aMorphScenePmxRudesheim [
from: aDocumentScenePmxRudesheim
	aMorphScenePmxRudesheim groupEntries
		add:
		{
			aDocumentScenePmxRudesheim nextMorphIndex.
			aDocumentScenePmxRudesheim nextFloat
		}.
]

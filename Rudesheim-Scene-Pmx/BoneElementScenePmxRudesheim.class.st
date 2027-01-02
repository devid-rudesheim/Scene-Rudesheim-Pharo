"
Bone morphs are not read: passed over.
"
Class {
	#name : 'BoneElementScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
BoneElementScenePmxRudesheim class >> readInto: aMorphScenePmxRudesheim
from: aDocumentScenePmxRudesheim [
	aDocumentScenePmxRudesheim
		skip:	aDocumentScenePmxRudesheim boneIndexSize + 28.
]

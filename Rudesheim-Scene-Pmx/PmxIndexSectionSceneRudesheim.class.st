"
The corners of the triangles, widened to four bytes.
"
Class {
	#name : 'PmxIndexSectionSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TReadWriteSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TReadWriteSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
PmxIndexSectionSceneRudesheim class >> read: aDocumentScenePmxRudesheim [
	|
		count
		data
	|

	count :=
		aDocumentScenePmxRudesheim
			nextSigned:	4.

	data :=
		ByteArray
			new:	count * 4.

	0
		to:	count - 1
		do:
		[ :each |
			data
				unsignedLongAt:	each * 4 + 1
				put:	aDocumentScenePmxRudesheim nextVertexIndex.
		].

	^ data.
]

{ #category : 'writing' }
PmxIndexSectionSceneRudesheim class >> write: aByteArray
to: aTargetDocumentScenePmxRudesheim [
	aTargetDocumentScenePmxRudesheim
		indices:	aByteArray.
]

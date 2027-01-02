"
An attribute that every vertex of a PMX file holds as it is. read: answers its column and recordSize the bytes of one vertex.
"
Trait {
	#name : 'TPmxRecordAttributeSceneRudesheim',
	#category : 'Rudesheim-Scene-Pmx-Attributes',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
TPmxRecordAttributeSceneRudesheim classSide >> read: aVerticesScenePmxRudesheim [
	^ self explicitRequirement.
]

{ #category : 'accessing' }
TPmxRecordAttributeSceneRudesheim classSide >> recordSize [
	^ self explicitRequirement.
]

{ #category : 'writing' }
TPmxRecordAttributeSceneRudesheim classSide >> write: aByteArray
to: aVerticesScenePmxRudesheim
at: anIndexInteger [
	"one record, as it is in the file"
	|
		size
		start
	|

	size := self recordSize.
	start := anIndexInteger * size.

	(
		self
			read:	aVerticesScenePmxRudesheim
	)
		replaceFrom:	start + 1
		to:	start + size
		with:	aByteArray
		startingAt:	1.
]

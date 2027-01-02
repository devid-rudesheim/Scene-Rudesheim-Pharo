"
Reads a value from a source and writes it to a destination. Override readFrom:into: only where the two cannot be told apart.
"
Trait {
	#name : 'TReadWriteSceneRudesheim',
	#category : 'Rudesheim-Scene-Import-Source',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Source'
}

{ #category : 'reading' }
TReadWriteSceneRudesheim classSide >> read: aSourceObject [
	^ self explicitRequirement.
]

{ #category : 'writing' }
TReadWriteSceneRudesheim classSide >> write: aValueObject
to: aDestinationObject [
	^ self explicitRequirement.
]

{ #category : 'reading' }
TReadWriteSceneRudesheim classSide >> readFrom: aSourceObject
into: aDestinationObject [
	self
		write:
		(
			self
				read:	aSourceObject
		)
		to:	aDestinationObject.
]

Class {
	#name : 'SourcePartPositionAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Import-Attributes',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Attributes'
}

{ #category : 'reading' }
SourcePartPositionAttributeSceneRudesheim class >> read: aSourcePartSceneRudesheim [
	^ aSourcePartSceneRudesheim positions.
]

{ #category : 'writing' }
SourcePartPositionAttributeSceneRudesheim class >> write: aByteArray
to: aSourcePartSceneRudesheim [
	aSourcePartSceneRudesheim
		positions:	aByteArray.
]

{ #category : 'converting' }
SourcePartPositionAttributeSceneRudesheim class >> convertedBy: aGeometryConverterSceneRudesheim [
	^ aGeometryConverterSceneRudesheim
		vectorsOf:	Rudesheim Scene Attribute Position
		with:
		[ :transform :each |
			transform
				transformPoint:	each.
		].
]

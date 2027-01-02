Class {
	#name : 'SourcePartNormalAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Import-Attributes',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Attributes'
}

{ #category : 'reading' }
SourcePartNormalAttributeSceneRudesheim class >> read: aSourcePartSceneRudesheim [
	^ aSourcePartSceneRudesheim normals.
]

{ #category : 'writing' }
SourcePartNormalAttributeSceneRudesheim class >> write: aByteArray
to: aSourcePartSceneRudesheim [
	aSourcePartSceneRudesheim
		normals:	aByteArray.
]

{ #category : 'converting' }
SourcePartNormalAttributeSceneRudesheim class >> convertedBy: aGeometryConverterSceneRudesheim [
	^ aGeometryConverterSceneRudesheim
		vectorsOf:	Rudesheim Scene Attribute Normal
		with:
		[ :transform :each |
			transform
				transformNormal:	each.
		].
]

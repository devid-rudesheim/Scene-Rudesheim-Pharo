Class {
	#name : 'SourcePartJointIndexAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Import-Attributes',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Attributes'
}

{ #category : 'reading' }
SourcePartJointIndexAttributeSceneRudesheim class >> read: aSourcePartSceneRudesheim [
	^ aSourcePartSceneRudesheim jointIndices.
]

{ #category : 'writing' }
SourcePartJointIndexAttributeSceneRudesheim class >> write: aByteArray
to: aSourcePartSceneRudesheim [
	aSourcePartSceneRudesheim
		jointIndices:	aByteArray.
]

{ #category : 'converting' }
SourcePartJointIndexAttributeSceneRudesheim class >> convertedBy: aGeometryConverterSceneRudesheim [
	^ aGeometryConverterSceneRudesheim jointIndices.
]

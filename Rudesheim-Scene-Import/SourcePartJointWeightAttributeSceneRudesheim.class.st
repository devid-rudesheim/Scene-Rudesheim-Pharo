Class {
	#name : 'SourcePartJointWeightAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Import-Attributes',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Attributes'
}

{ #category : 'reading' }
SourcePartJointWeightAttributeSceneRudesheim class >> read: aSourcePartSceneRudesheim [
	^ aSourcePartSceneRudesheim jointWeights.
]

{ #category : 'writing' }
SourcePartJointWeightAttributeSceneRudesheim class >> write: aByteArray
to: aSourcePartSceneRudesheim [
	aSourcePartSceneRudesheim
		jointWeights:	aByteArray.
]

{ #category : 'converting' }
SourcePartJointWeightAttributeSceneRudesheim class >> convertedBy: aGeometryConverterSceneRudesheim [
	^ aGeometryConverterSceneRudesheim
		attributeOf:	Rudesheim Scene Attribute JointWeight.
]

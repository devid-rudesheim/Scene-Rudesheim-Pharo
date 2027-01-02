"
The JointWeight column of the vertices of a PMX file. PMX has no names for its attributes, so there is no key.
"
Class {
	#name : 'PmxJointWeightAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Attributes',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
PmxJointWeightAttributeSceneRudesheim class >> read: aVerticesScenePmxRudesheim [
	^ aVerticesScenePmxRudesheim jointWeights.
]

"
Keeps nothing of the application's beside the models: what a builder does unless it is given something else.
"
Class {
	#name : 'NoAttachmentSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Import-Build',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Build'
}

{ #category : 'building' }
NoAttachmentSceneRudesheim class >> attachmentsFor: aGraphicsModelSceneRudesheim [
	^ #(  ).
]

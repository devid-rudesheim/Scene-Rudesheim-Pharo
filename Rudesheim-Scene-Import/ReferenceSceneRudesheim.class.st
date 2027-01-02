"
How a layer element reaches its values, independent of any format.
"
Class {
	#name : 'ReferenceSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Import-LayerElement',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'LayerElement'
}

{ #category : 'namespace' }
ReferenceSceneRudesheim class >> Direct [
	^ DirectReferenceSceneRudesheim.
]

{ #category : 'namespace' }
ReferenceSceneRudesheim class >> IndexToDirect [
	^ IndexToDirectReferenceSceneRudesheim.
]

{ #category : 'accessing' }
ReferenceSceneRudesheim class >> all [
	^
	{
		self Direct.
		self IndexToDirect
	}.
]

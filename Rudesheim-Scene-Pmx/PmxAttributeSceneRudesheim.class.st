"
The vertex attributes of a PMX file, in the order of the file.
"
Class {
	#name : 'PmxAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Attributes',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Attributes'
}

{ #category : 'accessing' }
PmxAttributeSceneRudesheim class >> geometric [
	"what each vertex begins with"
	^ Rudesheim Scene Attribute geometric.
]

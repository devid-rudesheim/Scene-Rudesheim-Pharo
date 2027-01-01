"
A vertex attribute, independent of any format. Each format reaches it through its own accessor (Vertices here; SourcePart, Gltf, Fbx and PMX are extensions of their packages).
"
Class {
	#name : 'AttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Attributes',
	#package : 'Rudesheim-Scene',
	#tag : 'Attributes'
}

{ #category : 'accessing' }
AttributeSceneRudesheim class >> Position [
	^ PositionAttributeSceneRudesheim.
]

{ #category : 'accessing' }
AttributeSceneRudesheim class >> Normal [
	^ NormalAttributeSceneRudesheim.
]

{ #category : 'accessing' }
AttributeSceneRudesheim class >> TextureCoordinate [
	^ TextureCoordinateAttributeSceneRudesheim.
]

{ #category : 'accessing' }
AttributeSceneRudesheim class >> JointIndex [
	^ JointIndexAttributeSceneRudesheim.
]

{ #category : 'accessing' }
AttributeSceneRudesheim class >> JointWeight [
	^ JointWeightAttributeSceneRudesheim.
]

{ #category : 'accessing' }
AttributeSceneRudesheim class >> geometric [
	^
	{
		self Position.
		self Normal.
		self TextureCoordinate
	}.
]

{ #category : 'accessing' }
AttributeSceneRudesheim class >> influence [
	^
	{
		self JointIndex.
		self JointWeight
	}.
]

{ #category : 'accessing' }
AttributeSceneRudesheim class >> all [
	^ self geometric , self influence.
]

"
One ByteArray per attribute. Right handed Y up, metres, texture origin at the top left.
"
Class {
	#name : 'VerticesSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'count',
		'positions',
		'normals',
		'textureCoordinates',
		'jointIndices',
		'jointWeights'
	],
	#category : 'Rudesheim-Scene-Assets',
	#package : 'Rudesheim-Scene',
	#tag : 'Assets'
}

{ #category : 'defaults' }
VerticesSceneRudesheim >> defaultCount [
	^ 0.
]

{ #category : 'accessing' }
VerticesSceneRudesheim >> count [
	^ count ifNil: [ count := self defaultCount ].
]

{ #category : 'accessing' }
VerticesSceneRudesheim >> count: anInteger [
	count := anInteger.
]

{ #category : 'defaults' }
VerticesSceneRudesheim >> defaultPositions [
	^ ByteArray new.
]

{ #category : 'accessing' }
VerticesSceneRudesheim >> positions [
	^ positions ifNil: [ positions := self defaultPositions ].
]

{ #category : 'accessing' }
VerticesSceneRudesheim >> positions: aByteArray [
	positions := aByteArray.
]

{ #category : 'defaults' }
VerticesSceneRudesheim >> defaultNormals [
	^ ByteArray new.
]

{ #category : 'accessing' }
VerticesSceneRudesheim >> normals [
	^ normals ifNil: [ normals := self defaultNormals ].
]

{ #category : 'accessing' }
VerticesSceneRudesheim >> normals: aByteArray [
	normals := aByteArray.
]

{ #category : 'defaults' }
VerticesSceneRudesheim >> defaultTextureCoordinates [
	^ ByteArray new.
]

{ #category : 'accessing' }
VerticesSceneRudesheim >> textureCoordinates [
	^ textureCoordinates ifNil: [ textureCoordinates := self defaultTextureCoordinates ].
]

{ #category : 'accessing' }
VerticesSceneRudesheim >> textureCoordinates: aByteArray [
	textureCoordinates := aByteArray.
]

{ #category : 'defaults' }
VerticesSceneRudesheim >> defaultJointIndices [
	^ ByteArray new.
]

{ #category : 'accessing' }
VerticesSceneRudesheim >> jointIndices [
	^ jointIndices ifNil: [ jointIndices := self defaultJointIndices ].
]

{ #category : 'accessing' }
VerticesSceneRudesheim >> jointIndices: aByteArray [
	jointIndices := aByteArray.
]

{ #category : 'defaults' }
VerticesSceneRudesheim >> defaultJointWeights [
	^ ByteArray new.
]

{ #category : 'accessing' }
VerticesSceneRudesheim >> jointWeights [
	^ jointWeights ifNil: [ jointWeights := self defaultJointWeights ].
]

{ #category : 'accessing' }
VerticesSceneRudesheim >> jointWeights: aByteArray [
	jointWeights := aByteArray.
]

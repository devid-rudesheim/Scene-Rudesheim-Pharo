"
uint32 vertex indices and float32 x 3 position deltas.
"
Class {
	#name : 'MorphSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'vertexIndices',
		'deltas'
	],
	#category : 'Rudesheim-Scene-Assets',
	#package : 'Rudesheim-Scene',
	#tag : 'Assets'
}

{ #category : 'defaults' }
MorphSceneRudesheim >> defaultName [
	^ ''.
]

{ #category : 'accessing' }
MorphSceneRudesheim >> name [
	^ name ifNil: [ name := self defaultName ].
]

{ #category : 'accessing' }
MorphSceneRudesheim >> name: aString [
	name := aString.
]

{ #category : 'defaults' }
MorphSceneRudesheim >> defaultVertexIndices [
	^ ByteArray new.
]

{ #category : 'accessing' }
MorphSceneRudesheim >> vertexIndices [
	^ vertexIndices ifNil: [ vertexIndices := self defaultVertexIndices ].
]

{ #category : 'accessing' }
MorphSceneRudesheim >> vertexIndices: aByteArray [
	vertexIndices := aByteArray.
]

{ #category : 'defaults' }
MorphSceneRudesheim >> defaultDeltas [
	^ ByteArray new.
]

{ #category : 'accessing' }
MorphSceneRudesheim >> deltas [
	^ deltas ifNil: [ deltas := self defaultDeltas ].
]

{ #category : 'accessing' }
MorphSceneRudesheim >> deltas: aByteArray [
	deltas := aByteArray.
]

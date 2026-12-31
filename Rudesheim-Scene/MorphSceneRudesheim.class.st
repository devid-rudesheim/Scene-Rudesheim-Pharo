"
uint32 vertex indices and float32 x 3 position deltas. normalDeltas: float32 x 3 per index, empty when the source has none.
"
Class {
	#name : 'MorphSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'vertexIndices',
		'deltas',
		'normalDeltas'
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
	^ name
		ifNil:
		[
			name := self defaultName.
		].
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
	^ vertexIndices
		ifNil:
		[
			vertexIndices := self defaultVertexIndices.
		].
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
	^ deltas
		ifNil:
		[
			deltas := self defaultDeltas.
		].
]

{ #category : 'accessing' }
MorphSceneRudesheim >> deltas: aByteArray [
	deltas := aByteArray.
]

{ #category : 'defaults' }
MorphSceneRudesheim >> defaultNormalDeltas [
	^ ByteArray new.
]

{ #category : 'accessing' }
MorphSceneRudesheim >> normalDeltas [
	^ normalDeltas
		ifNil:
		[
			normalDeltas := self defaultNormalDeltas.
		].
]

{ #category : 'accessing' }
MorphSceneRudesheim >> normalDeltas: aByteArray [
	normalDeltas := aByteArray.
]

{ #category : 'instance creation' }
MorphSceneRudesheim class >> name: aNameString
vertexIndices: aVertexByteArray
deltas: aDeltaByteArray [
	^ self new
		setName:	aNameString
		vertexIndices:	aVertexByteArray
		deltas:	aDeltaByteArray;
		yourself.
]

{ #category : 'instance creation' }
MorphSceneRudesheim class >> name: aNameString
vertexIndices: aVertexByteArray
deltas: aDeltaByteArray
normalDeltas: aNormalByteArray [
	^ self new
		setName:	aNameString
		vertexIndices:	aVertexByteArray
		deltas:	aDeltaByteArray
		normalDeltas:	aNormalByteArray;
		yourself.
]

{ #category : 'initialization' }
MorphSceneRudesheim >> setName: aNameString
vertexIndices: aVertexByteArray
deltas: aDeltaByteArray [
	name := aNameString.
	vertexIndices := aVertexByteArray.
	deltas := aDeltaByteArray.
]

{ #category : 'initialization' }
MorphSceneRudesheim >> setName: aNameString
vertexIndices: aVertexByteArray
deltas: aDeltaByteArray
normalDeltas: aNormalByteArray [
	name := aNameString.
	vertexIndices := aVertexByteArray.
	deltas := aDeltaByteArray.
	normalDeltas := aNormalByteArray.
]

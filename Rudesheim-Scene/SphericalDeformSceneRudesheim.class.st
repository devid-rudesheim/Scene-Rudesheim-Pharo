"
Vertices that the source deforms spherically (PMX SDEF). parameters: float32 x 9 per vertex, the centre C and the two radius points R0 and R1. A renderer that ignores them skins these vertices linearly.
"
Class {
	#name : 'SphericalDeformSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'vertexIndices',
		'parameters'
	],
	#category : 'Rudesheim-Scene-Assets',
	#package : 'Rudesheim-Scene',
	#tag : 'Assets'
}

{ #category : 'defaults' }
SphericalDeformSceneRudesheim >> defaultVertexIndices [
	^ ByteArray new.
]

{ #category : 'accessing' }
SphericalDeformSceneRudesheim >> vertexIndices [
	^ vertexIndices
		ifNil:
		[
			vertexIndices := self defaultVertexIndices.
		].
]

{ #category : 'accessing' }
SphericalDeformSceneRudesheim >> vertexIndices: aByteArray [
	vertexIndices := aByteArray.
]

{ #category : 'defaults' }
SphericalDeformSceneRudesheim >> defaultParameters [
	^ ByteArray new.
]

{ #category : 'accessing' }
SphericalDeformSceneRudesheim >> parameters [
	^ parameters
		ifNil:
		[
			parameters := self defaultParameters.
		].
]

{ #category : 'accessing' }
SphericalDeformSceneRudesheim >> parameters: aByteArray [
	parameters := aByteArray.
]

{ #category : 'instance creation' }
SphericalDeformSceneRudesheim class >> vertexIndices: aVertexByteArray
parameters: aParameterByteArray [
	^ self new
		setVertexIndices:	aVertexByteArray
		parameters:	aParameterByteArray;
		yourself.
]

{ #category : 'initialization' }
SphericalDeformSceneRudesheim >> setVertexIndices: aVertexByteArray
parameters: aParameterByteArray [
	vertexIndices := aVertexByteArray.
	parameters := aParameterByteArray.
]

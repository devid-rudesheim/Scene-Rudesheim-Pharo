"
Reads the rigid bodies and joints that follow the morphs and the display frames, in file coordinates.
"
Class {
	#name : 'PhysicsReaderScenePmxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'document',
		'bodies',
		'joints'
	],
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'instance creation' }
PhysicsReaderScenePmxRudesheim class >> on: aDocumentScenePmxRudesheim [
	^ self new
		setDocument:	aDocumentScenePmxRudesheim;
		yourself.
]

{ #category : 'defaults' }
PhysicsReaderScenePmxRudesheim >> defaultDocument [
	^ self
		error:	'document is not set'.
]

{ #category : 'accessing' }
PhysicsReaderScenePmxRudesheim >> document [
	^ document
		ifNil:
		[
			document := self defaultDocument.
		].
]

{ #category : 'defaults' }
PhysicsReaderScenePmxRudesheim >> defaultBodies [
	^ self
		error:	'bodies is not set'.
]

{ #category : 'accessing' }
PhysicsReaderScenePmxRudesheim >> bodies [
	^ bodies
		ifNil:
		[
			bodies := self defaultBodies.
		].
]

{ #category : 'defaults' }
PhysicsReaderScenePmxRudesheim >> defaultJoints [
	^ self
		error:	'joints is not set'.
]

{ #category : 'accessing' }
PhysicsReaderScenePmxRudesheim >> joints [
	^ joints
		ifNil:
		[
			joints := self defaultJoints.
		].
]

{ #category : 'initialization' }
PhysicsReaderScenePmxRudesheim >> setDocument: aDocumentScenePmxRudesheim [
	document := aDocumentScenePmxRudesheim.
	self read.
]

{ #category : 'reading' }
PhysicsReaderScenePmxRudesheim >> read [
	|
		source
	|

	source := self document.

	Rudesheim Scene Section PMX physics
		do:
		[ :each |
			each PMX
				readFrom:	source
				into:	self.
		].

	source isAtEnd
		ifFalse:
		[
			self
				error:	'bytes are left after the joints'.
		].
]


{ #category : 'accessing' }
PhysicsReaderScenePmxRudesheim >> bodies: aBodiesPhysicsSceneRudesheim [
	bodies := aBodiesPhysicsSceneRudesheim.
]

{ #category : 'accessing' }
PhysicsReaderScenePmxRudesheim >> joints: aJointsPhysicsSceneRudesheim [
	joints := aJointsPhysicsSceneRudesheim.
]

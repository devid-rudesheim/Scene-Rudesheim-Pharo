"
What a reader answers: everything in the coordinates of the file.
"
Class {
	#name : 'SourceModelSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'source',
		'license',
		'contentHash',
		'convention',
		'parts',
		'bones',
		'bodies',
		'joints'
	],
	#category : 'Rudesheim-Scene-Import-Source',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Source'
}

{ #category : 'defaults' }
SourceModelSceneRudesheim >> defaultName [
	^ ''.
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> name [
	^ name
		ifNil:
		[
			name := self defaultName.
		].
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> name: aString [
	name := aString.
]

{ #category : 'defaults' }
SourceModelSceneRudesheim >> defaultSource [
	^ ''.
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> source [
	^ source
		ifNil:
		[
			source := self defaultSource.
		].
]

{ #category : 'defaults' }
SourceModelSceneRudesheim >> defaultLicense [
	^ ''.
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> license [
	^ license
		ifNil:
		[
			license := self defaultLicense.
		].
]

{ #category : 'defaults' }
SourceModelSceneRudesheim >> defaultContentHash [
	^ ''.
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> contentHash [
	^ contentHash
		ifNil:
		[
			contentHash := self defaultContentHash.
		].
]

{ #category : 'defaults' }
SourceModelSceneRudesheim >> defaultConvention [
	^ Rudesheim Scene Convention new.
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> convention [
	^ convention
		ifNil:
		[
			convention := self defaultConvention.
		].
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> convention: aConventionSceneRudesheim [
	convention := aConventionSceneRudesheim.
]

{ #category : 'defaults' }
SourceModelSceneRudesheim >> defaultParts [
	^ #(  ).
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> parts [
	^ parts
		ifNil:
		[
			parts := self defaultParts.
		].
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> parts: anArray [
	parts := anArray.
]

{ #category : 'defaults' }
SourceModelSceneRudesheim >> defaultBones [
	^ #(  ).
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> bones [
	^ bones
		ifNil:
		[
			bones := self defaultBones.
		].
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> bones: anArray [
	bones := anArray.
]

{ #category : 'defaults' }
SourceModelSceneRudesheim >> defaultBodies [
	^ Rudesheim Scene BodiesPhysics new.
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> bodies [
	^ bodies
		ifNil:
		[
			bodies := self defaultBodies.
		].
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> bodies: aBodiesPhysicsSceneRudesheim [
	bodies := aBodiesPhysicsSceneRudesheim.
]

{ #category : 'defaults' }
SourceModelSceneRudesheim >> defaultJoints [
	^ Rudesheim Scene JointsPhysics new.
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> joints [
	^ joints
		ifNil:
		[
			joints := self defaultJoints.
		].
]

{ #category : 'accessing' }
SourceModelSceneRudesheim >> joints: aJointsPhysicsSceneRudesheim [
	joints := aJointsPhysicsSceneRudesheim.
]

{ #category : 'converting' }
SourceModelSceneRudesheim >> unusedBoneName [
	|
		names
		name
		number
	|

	names :=
	(
		self bones
			collect:
			[ :each |
				each name.
			]
	) asSet.

	name := 'modelRoot'.
	number := 1.
	[
		names
			includes:	name.
	]
		whileTrue:
		[
			number := number + 1.
			name := 'modelRoot' , number printString.
		].

	^ name.
]

{ #category : 'converting' }
SourceModelSceneRudesheim >> bindUnweightedParts [
	"so that every vertex follows a bone: parts without weights get one still root bone, added last"
	|
		unweighted
	|

	unweighted :=
		self parts
			select:
			[ :each |
				each jointWeights isEmpty.
			].

	unweighted isEmpty
		ifTrue:
		[
			^ self.
		].

	self
		bones:
			self bones asArray ,
			{
				Rudesheim Scene SourceBone
					named:	self unusedBoneName
			}.

	unweighted
		do:
		[ :each |
			each
				bindToBone:	self bones size - 1.
		].
]

{ #category : 'instance creation' }
SourceModelSceneRudesheim class >> fromDocumentReader: aDocumentReaderSceneRudesheim [
	^ self new
		setFromDocumentReader:	aDocumentReaderSceneRudesheim;
		yourself.
]

{ #category : 'initialization' }
SourceModelSceneRudesheim >> setFromDocumentReader: aDocumentReaderSceneRudesheim [
	convention := aDocumentReaderSceneRudesheim convention.
	parts := aDocumentReaderSceneRudesheim parts.
	bones := aDocumentReaderSceneRudesheim bones.
	bodies := aDocumentReaderSceneRudesheim bodies.
	joints := aDocumentReaderSceneRudesheim joints.
]

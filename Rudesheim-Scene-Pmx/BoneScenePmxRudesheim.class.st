"
A bone of a PMX file. inheritances is empty or holds one { source bone. ratio }; solvers is empty or holds one InverseKinematicsSceneVmdRudesheim.
"
Class {
	#name : 'BoneScenePmxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'head',
		'parent',
		'level',
		'flags',
		'inheritances',
		'solvers'
	],
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'instance creation' }
BoneScenePmxRudesheim class >> readFrom: aDocumentScenePmxRudesheim [
	^ self new
		setFromDocument:	aDocumentScenePmxRudesheim;
		yourself.
]

{ #category : 'defaults' }
BoneScenePmxRudesheim >> defaultName [
	^ ''.
]

{ #category : 'accessing' }
BoneScenePmxRudesheim >> name [
	^ name
		ifNil:
		[
			name := self defaultName.
		].
]

{ #category : 'defaults' }
BoneScenePmxRudesheim >> defaultHead [
	^ #( 0 0 0 ).
]

{ #category : 'accessing' }
BoneScenePmxRudesheim >> head [
	^ head
		ifNil:
		[
			head := self defaultHead.
		].
]

{ #category : 'defaults' }
BoneScenePmxRudesheim >> defaultParent [
	^ -1.
]

{ #category : 'accessing' }
BoneScenePmxRudesheim >> parent [
	^ parent
		ifNil:
		[
			parent := self defaultParent.
		].
]

{ #category : 'defaults' }
BoneScenePmxRudesheim >> defaultLevel [
	^ 0.
]

{ #category : 'accessing' }
BoneScenePmxRudesheim >> level [
	^ level
		ifNil:
		[
			level := self defaultLevel.
		].
]

{ #category : 'defaults' }
BoneScenePmxRudesheim >> defaultFlags [
	^ 0.
]

{ #category : 'accessing' }
BoneScenePmxRudesheim >> flags [
	^ flags
		ifNil:
		[
			flags := self defaultFlags.
		].
]

{ #category : 'defaults' }
BoneScenePmxRudesheim >> defaultInheritances [
	^ #(  ).
]

{ #category : 'accessing' }
BoneScenePmxRudesheim >> inheritances [
	^ inheritances
		ifNil:
		[
			inheritances := self defaultInheritances.
		].
]

{ #category : 'defaults' }
BoneScenePmxRudesheim >> defaultSolvers [
	^ #(  ).
]

{ #category : 'accessing' }
BoneScenePmxRudesheim >> solvers [
	^ solvers
		ifNil:
		[
			solvers := self defaultSolvers.
		].
]

{ #category : 'testing' }
BoneScenePmxRudesheim >> isAfterPhysics [
	^ self flags
		anyMask:	16r1000.
]

{ #category : 'testing' }
BoneScenePmxRudesheim >> isRotationAppended [
	^ self flags
		anyMask:	16r100.
]

{ #category : 'testing' }
BoneScenePmxRudesheim >> isTranslationAppended [
	^ self flags
		anyMask:	16r200.
]

{ #category : 'testing' }
BoneScenePmxRudesheim >> isLocalAppended [
	^ self flags
		anyMask:	16r80.
]

{ #category : 'initialization' }
BoneScenePmxRudesheim >> setFromDocument: aDocumentScenePmxRudesheim [
	|
		bits
	|

	name := aDocumentScenePmxRudesheim nextText.
	"the English name"
	aDocumentScenePmxRudesheim nextText.

	head :=
		aDocumentScenePmxRudesheim
			nextFloats:	3.

	parent := aDocumentScenePmxRudesheim nextBoneIndex.

	level :=
		aDocumentScenePmxRudesheim
			nextSigned:	4.

	flags :=
		aDocumentScenePmxRudesheim
			nextUnsigned:	2.

	self
		skipTailFrom:	aDocumentScenePmxRudesheim.

	bits := self flags.

	(
		bits
			anyMask:	16r300
	)
		ifTrue:
		[
			inheritances :=
			{
				{
					aDocumentScenePmxRudesheim nextBoneIndex.
					aDocumentScenePmxRudesheim nextFloat
				}
			}.
		].

	"fixed axis, local axes and external parent"
	(
		bits
			anyMask:	16r400
	)
		ifTrue:
		[
			aDocumentScenePmxRudesheim
				skip:	12.
		].

	(
		bits
			anyMask:	16r800
	)
		ifTrue:
		[
			aDocumentScenePmxRudesheim
				skip:	24.
		].

	(
		bits
			anyMask:	16r2000
	)
		ifTrue:
		[
			aDocumentScenePmxRudesheim
				skip:	4.
		].

	(
		bits
			anyMask:	16r20
	)
		ifTrue:
		[
			solvers :=
			{
				Rudesheim Scene Vmd InverseKinematics
					fromPmxDocument:	aDocumentScenePmxRudesheim
			}.
		].
]

{ #category : 'reading' }
BoneScenePmxRudesheim >> skipTailFrom: aDocumentScenePmxRudesheim [
	"the tail is a bone or an offset"
	(
		self flags
			anyMask:	1
	)
		ifTrue:
		[
			^ aDocumentScenePmxRudesheim
				skip:	aDocumentScenePmxRudesheim boneIndexSize.
		].

	aDocumentScenePmxRudesheim
		skip:	12.
]

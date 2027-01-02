"
PMX 2.0.
"
Class {
	#name : 'ReaderScenePmxRudesheim',
	#superclass : 'DocumentReaderSceneRudesheim',
	#instVars : [
		'appliedMorphNames',
		'document',
		'physics'
	],
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'testing' }
ReaderScenePmxRudesheim class >> canRead: aFileReference [
	^ 'pmx' = aFileReference extension asLowercase.
]

{ #category : 'reading' }
ReaderScenePmxRudesheim class >> convention [
	|
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	^ sceneNamespace Convention
		unit:	0.08
		basis:
		(
			sceneNamespace Affine
				scaleX:	1
				y:	1
				z:	-1
		).
]

{ #category : 'reading' }
ReaderScenePmxRudesheim >> convention [
	^ self class convention.
]

{ #category : 'defaults' }
ReaderScenePmxRudesheim >> defaultAppliedMorphNames [
	^ #(  ).
]

{ #category : 'accessing' }
ReaderScenePmxRudesheim >> appliedMorphNames [
	^ appliedMorphNames
		ifNil:
		[
			appliedMorphNames := self defaultAppliedMorphNames.
		].
]

{ #category : 'defaults' }
ReaderScenePmxRudesheim >> defaultDocument [
	^ self
		error:	'document is not set'.
]

{ #category : 'accessing' }
ReaderScenePmxRudesheim >> document [
	^ document
		ifNil:
		[
			document := self defaultDocument.
		].
]

{ #category : 'defaults' }
ReaderScenePmxRudesheim >> defaultPhysics [
	^ Rudesheim Scene PMX PhysicsReader
		on:	self document.
]

{ #category : 'accessing' }
ReaderScenePmxRudesheim >> physics [
	^ physics
		ifNil:
		[
			physics := self defaultPhysics.
		].
]

{ #category : 'reading' }
ReaderScenePmxRudesheim >> read: aSourceFileReference
entry: aSourceManifestEntrySceneRudesheim [
	appliedMorphNames := aSourceManifestEntrySceneRudesheim appliedMorphNames.

	^ super
		read:	aSourceFileReference
		entry:	aSourceManifestEntrySceneRudesheim.
]

{ #category : 'reading' }
ReaderScenePmxRudesheim >> open: aSourceFileReference [
	document :=
		Rudesheim Scene PMX Document
			onFile:	aSourceFileReference
			appliedMorphNames:	self appliedMorphNames.
]

{ #category : 'accessing' }
ReaderScenePmxRudesheim >> parts [
	^
	{
		Rudesheim Scene SourcePart
			fromPmxDocument:	self document
	}.
]

{ #category : 'accessing' }
ReaderScenePmxRudesheim >> bones [
	|
		sourceBoneClass
	|

	sourceBoneClass := Rudesheim Scene SourceBone.

	^ self document bones
		collect:
		[ :each |
			sourceBoneClass
				fromPmxBone:	each.
		].
]

{ #category : 'accessing' }
ReaderScenePmxRudesheim >> bodies [
	^ self physics bodies.
]

{ #category : 'accessing' }
ReaderScenePmxRudesheim >> joints [
	^ self physics joints.
]

{ #category : 'reading' }
ReaderScenePmxRudesheim >> readRig: aFileReference [
	|
		modelDocument
		rigBoneClass
		vmdClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	vmdClass := sceneNamespace Vmd.
	rigBoneClass := vmdClass RigBone.

	modelDocument :=
		sceneNamespace PMX Document
			onFile:	aFileReference
			appliedMorphNames:	#(  ).

	^ vmdClass Rig
		bones:
		(
			modelDocument bones
				collect:
				[ :each |
					rigBoneClass
						fromPmxBone:	each.
				]
		)
		morphNames:
		(
			modelDocument morphs
				collect:	#name
		)
		convention:	self convention.
]

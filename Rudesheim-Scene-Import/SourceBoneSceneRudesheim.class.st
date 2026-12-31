"
rest is the transform of the bone in the space of the whole source model. parent is -1 for a root.
"
Class {
	#name : 'SourceBoneSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'parent',
		'rest'
	],
	#category : 'Rudesheim-Scene-Import-Source',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Source'
}

{ #category : 'defaults' }
SourceBoneSceneRudesheim >> defaultName [
	^ ''.
]

{ #category : 'accessing' }
SourceBoneSceneRudesheim >> name [
	^ name
		ifNil:
		[
			name := self defaultName.
		].
]

{ #category : 'accessing' }
SourceBoneSceneRudesheim >> name: aString [
	name := aString.
]

{ #category : 'defaults' }
SourceBoneSceneRudesheim >> defaultParent [
	^ -1.
]

{ #category : 'accessing' }
SourceBoneSceneRudesheim >> parent [
	^ parent
		ifNil:
		[
			parent := self defaultParent.
		].
]

{ #category : 'accessing' }
SourceBoneSceneRudesheim >> parent: anInteger [
	parent := anInteger.
]

{ #category : 'defaults' }
SourceBoneSceneRudesheim >> defaultRest [
	^ Rudesheim Scene Affine identity.
]

{ #category : 'accessing' }
SourceBoneSceneRudesheim >> rest [
	^ rest
		ifNil:
		[
			rest := self defaultRest.
		].
]

{ #category : 'accessing' }
SourceBoneSceneRudesheim >> rest: anAffineSceneRudesheim [
	rest := anAffineSceneRudesheim.
]

{ #category : 'instance creation' }
SourceBoneSceneRudesheim class >> name: aNameString
parent: aParentInteger
rest: aRestAffineSceneRudesheim [
	^ self new
		setName:	aNameString
		parent:	aParentInteger
		rest:	aRestAffineSceneRudesheim;
		yourself.
]

{ #category : 'instance creation' }
SourceBoneSceneRudesheim class >> named: aNameString [
	^ self new
		setName:	aNameString;
		yourself.
]

{ #category : 'initialization' }
SourceBoneSceneRudesheim >> setName: aNameString
parent: aParentInteger
rest: aRestAffineSceneRudesheim [
	name := aNameString.
	parent := aParentInteger.
	rest := aRestAffineSceneRudesheim.
]

{ #category : 'initialization' }
SourceBoneSceneRudesheim >> setName: aNameString [
	name := aNameString.
]

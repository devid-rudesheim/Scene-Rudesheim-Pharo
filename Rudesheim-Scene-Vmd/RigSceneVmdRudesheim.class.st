"
What a VMD motion needs of the model it moves: the bones with their constraints, the morph names and the convention of the model file.
"
Class {
	#name : 'RigSceneVmdRudesheim',
	#superclass : 'Object',
	#instVars : [
		'bones',
		'morphNames',
		'convention'
	],
	#category : 'Rudesheim-Scene-Vmd-Rig',
	#package : 'Rudesheim-Scene-Vmd',
	#tag : 'Rig'
}

{ #category : 'defaults' }
RigSceneVmdRudesheim >> defaultBones [
	^ #(  ).
]

{ #category : 'accessing' }
RigSceneVmdRudesheim >> bones [
	^ bones
		ifNil:
		[
			bones := self defaultBones.
		].
]

{ #category : 'accessing' }
RigSceneVmdRudesheim >> bones: anArray [
	bones := anArray.
]

{ #category : 'defaults' }
RigSceneVmdRudesheim >> defaultMorphNames [
	^ #(  ).
]

{ #category : 'accessing' }
RigSceneVmdRudesheim >> morphNames [
	^ morphNames
		ifNil:
		[
			morphNames := self defaultMorphNames.
		].
]

{ #category : 'accessing' }
RigSceneVmdRudesheim >> morphNames: anArray [
	morphNames := anArray.
]

{ #category : 'defaults' }
RigSceneVmdRudesheim >> defaultConvention [
	^ Rudesheim Scene Convention new.
]

{ #category : 'accessing' }
RigSceneVmdRudesheim >> convention [
	^ convention
		ifNil:
		[
			convention := self defaultConvention.
		].
]

{ #category : 'accessing' }
RigSceneVmdRudesheim >> convention: aConventionSceneRudesheim [
	convention := aConventionSceneRudesheim.
]

{ #category : 'instance creation' }
RigSceneVmdRudesheim class >> bones: aBoneArray
morphNames: aNameArray
convention: aConventionSceneRudesheim [
	^ self new
		setBones:	aBoneArray
		morphNames:	aNameArray
		convention:	aConventionSceneRudesheim;
		yourself.
]

{ #category : 'initialization' }
RigSceneVmdRudesheim >> setBones: aBoneArray
morphNames: aNameArray
convention: aConventionSceneRudesheim [
	bones := aBoneArray.
	morphNames := aNameArray.
	convention := aConventionSceneRudesheim.
]

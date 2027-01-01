"
The bone that owns this pulls target to its own position by turning links, ordered from the target towards the root. unitAngle limits one step.
"
Class {
	#name : 'InverseKinematicsSceneVmdRudesheim',
	#superclass : 'Object',
	#instVars : [
		'target',
		'loopCount',
		'unitAngle',
		'links'
	],
	#category : 'Rudesheim-Scene-Vmd-Rig',
	#package : 'Rudesheim-Scene-Vmd',
	#tag : 'Rig'
}

{ #category : 'defaults' }
InverseKinematicsSceneVmdRudesheim >> defaultTarget [
	^ self
		error:	'target is not set'.
]

{ #category : 'accessing' }
InverseKinematicsSceneVmdRudesheim >> target [
	^ target
		ifNil:
		[
			target := self defaultTarget.
		].
]

{ #category : 'accessing' }
InverseKinematicsSceneVmdRudesheim >> target: anInteger [
	target := anInteger.
]

{ #category : 'defaults' }
InverseKinematicsSceneVmdRudesheim >> defaultLoopCount [
	^ 1.
]

{ #category : 'accessing' }
InverseKinematicsSceneVmdRudesheim >> loopCount [
	^ loopCount
		ifNil:
		[
			loopCount := self defaultLoopCount.
		].
]

{ #category : 'accessing' }
InverseKinematicsSceneVmdRudesheim >> loopCount: anInteger [
	loopCount := anInteger.
]

{ #category : 'defaults' }
InverseKinematicsSceneVmdRudesheim >> defaultUnitAngle [
	^ Float pi.
]

{ #category : 'accessing' }
InverseKinematicsSceneVmdRudesheim >> unitAngle [
	^ unitAngle
		ifNil:
		[
			unitAngle := self defaultUnitAngle.
		].
]

{ #category : 'accessing' }
InverseKinematicsSceneVmdRudesheim >> unitAngle: aNumber [
	unitAngle := aNumber.
]

{ #category : 'defaults' }
InverseKinematicsSceneVmdRudesheim >> defaultLinks [
	^ #(  ).
]

{ #category : 'accessing' }
InverseKinematicsSceneVmdRudesheim >> links [
	^ links
		ifNil:
		[
			links := self defaultLinks.
		].
]

{ #category : 'accessing' }
InverseKinematicsSceneVmdRudesheim >> links: anArray [
	links := anArray.
]

{ #category : 'instance creation' }
InverseKinematicsSceneVmdRudesheim class >> target: aTargetInteger
loopCount: aCountInteger
unitAngle: anAngleNumber
links: aLinkArray [
	^ self new
		setTarget:	aTargetInteger
		loopCount:	aCountInteger
		unitAngle:	anAngleNumber
		links:	aLinkArray;
		yourself.
]

{ #category : 'initialization' }
InverseKinematicsSceneVmdRudesheim >> setTarget: aTargetInteger
loopCount: aCountInteger
unitAngle: anAngleNumber
links: aLinkArray [
	target := aTargetInteger.
	loopCount := aCountInteger.
	unitAngle := anAngleNumber.
	links := aLinkArray.
]

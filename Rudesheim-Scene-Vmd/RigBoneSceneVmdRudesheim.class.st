"
A bone with the constraints of an MMD rig. level and isAfterPhysics give the order of evaluation. The append source is a bone number, -1 for none. inverseKinematics holds no or one InverseKinematicsSceneVmdRudesheim.
"
Class {
	#name : 'RigBoneSceneVmdRudesheim',
	#superclass : 'SourceBoneSceneRudesheim',
	#instVars : [
		'level',
		'isAfterPhysics',
		'appendSource',
		'appendRatio',
		'isRotationAppended',
		'isTranslationAppended',
		'inverseKinematics'
	],
	#category : 'Rudesheim-Scene-Vmd-Rig',
	#package : 'Rudesheim-Scene-Vmd',
	#tag : 'Rig'
}

{ #category : 'defaults' }
RigBoneSceneVmdRudesheim >> defaultLevel [
	^ 0.
]

{ #category : 'accessing' }
RigBoneSceneVmdRudesheim >> level [
	^ level
		ifNil:
		[
			level := self defaultLevel.
		].
]

{ #category : 'accessing' }
RigBoneSceneVmdRudesheim >> level: anInteger [
	level := anInteger.
]

{ #category : 'defaults' }
RigBoneSceneVmdRudesheim >> defaultIsAfterPhysics [
	^ false.
]

{ #category : 'accessing' }
RigBoneSceneVmdRudesheim >> isAfterPhysics [
	^ isAfterPhysics
		ifNil:
		[
			isAfterPhysics := self defaultIsAfterPhysics.
		].
]

{ #category : 'defaults' }
RigBoneSceneVmdRudesheim >> defaultAppendSource [
	^ -1.
]

{ #category : 'accessing' }
RigBoneSceneVmdRudesheim >> appendSource [
	^ appendSource
		ifNil:
		[
			appendSource := self defaultAppendSource.
		].
]

{ #category : 'accessing' }
RigBoneSceneVmdRudesheim >> appendSource: anInteger [
	appendSource := anInteger.
]

{ #category : 'defaults' }
RigBoneSceneVmdRudesheim >> defaultAppendRatio [
	^ 0.
]

{ #category : 'accessing' }
RigBoneSceneVmdRudesheim >> appendRatio [
	^ appendRatio
		ifNil:
		[
			appendRatio := self defaultAppendRatio.
		].
]

{ #category : 'accessing' }
RigBoneSceneVmdRudesheim >> appendRatio: aNumber [
	appendRatio := aNumber.
]

{ #category : 'defaults' }
RigBoneSceneVmdRudesheim >> defaultIsRotationAppended [
	^ false.
]

{ #category : 'accessing' }
RigBoneSceneVmdRudesheim >> isRotationAppended [
	^ isRotationAppended
		ifNil:
		[
			isRotationAppended := self defaultIsRotationAppended.
		].
]

{ #category : 'accessing' }
RigBoneSceneVmdRudesheim >> isRotationAppended: aBoolean [
	isRotationAppended := aBoolean.
]

{ #category : 'defaults' }
RigBoneSceneVmdRudesheim >> defaultIsTranslationAppended [
	^ false.
]

{ #category : 'accessing' }
RigBoneSceneVmdRudesheim >> isTranslationAppended [
	^ isTranslationAppended
		ifNil:
		[
			isTranslationAppended := self defaultIsTranslationAppended.
		].
]

{ #category : 'accessing' }
RigBoneSceneVmdRudesheim >> isTranslationAppended: aBoolean [
	isTranslationAppended := aBoolean.
]

{ #category : 'defaults' }
RigBoneSceneVmdRudesheim >> defaultInverseKinematics [
	^ #(  ).
]

{ #category : 'accessing' }
RigBoneSceneVmdRudesheim >> inverseKinematics [
	^ inverseKinematics
		ifNil:
		[
			inverseKinematics := self defaultInverseKinematics.
		].
]

{ #category : 'accessing' }
RigBoneSceneVmdRudesheim >> inverseKinematics: anArray [
	inverseKinematics := anArray.
]

{ #category : 'testing' }
RigBoneSceneVmdRudesheim >> precedes: aRigBoneSceneVmdRudesheim
ifTied: aBlockClosure [
	"the order of evaluation. Bones of the same rank are left to aBlockClosure"
	self isAfterPhysics = aRigBoneSceneVmdRudesheim isAfterPhysics
		ifFalse:
		[
			^ aRigBoneSceneVmdRudesheim isAfterPhysics.
		].

	self level = aRigBoneSceneVmdRudesheim level
		ifFalse:
		[
			^ self level < aRigBoneSceneVmdRudesheim level.
		].

	^ aBlockClosure value.
]

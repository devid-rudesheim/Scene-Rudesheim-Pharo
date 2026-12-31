"
Bones in file order. heads: float32 x 3, rotations: quaternion float32 x 4 (rest pose, model space). jointSlots: int32, -1 for a bone that skins no vertex. inverseBindMatrices: float32 3 x 4 rows, one per joint slot.
"
Class {
	#name : 'SkeletonSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'names',
		'parents',
		'heads',
		'rotations',
		'jointSlots',
		'inverseBindMatrices'
	],
	#category : 'Rudesheim-Scene-Assets',
	#package : 'Rudesheim-Scene',
	#tag : 'Assets'
}

{ #category : 'defaults' }
SkeletonSceneRudesheim >> defaultNames [
	^ #(  ).
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> names [
	^ names
		ifNil:
		[
			names := self defaultNames.
		].
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> names: anArray [
	names := anArray.
]

{ #category : 'defaults' }
SkeletonSceneRudesheim >> defaultParents [
	^ ByteArray new.
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> parents [
	^ parents
		ifNil:
		[
			parents := self defaultParents.
		].
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> parents: aByteArray [
	parents := aByteArray.
]

{ #category : 'defaults' }
SkeletonSceneRudesheim >> defaultHeads [
	^ ByteArray new.
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> heads [
	^ heads
		ifNil:
		[
			heads := self defaultHeads.
		].
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> heads: aByteArray [
	heads := aByteArray.
]

{ #category : 'defaults' }
SkeletonSceneRudesheim >> defaultRotations [
	^ ByteArray new.
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> rotations [
	^ rotations
		ifNil:
		[
			rotations := self defaultRotations.
		].
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> rotations: aByteArray [
	rotations := aByteArray.
]

{ #category : 'defaults' }
SkeletonSceneRudesheim >> defaultJointSlots [
	^ ByteArray new.
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> jointSlots [
	^ jointSlots
		ifNil:
		[
			jointSlots := self defaultJointSlots.
		].
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> jointSlots: aByteArray [
	jointSlots := aByteArray.
]

{ #category : 'defaults' }
SkeletonSceneRudesheim >> defaultInverseBindMatrices [
	^ ByteArray new.
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> inverseBindMatrices [
	^ inverseBindMatrices
		ifNil:
		[
			inverseBindMatrices := self defaultInverseBindMatrices.
		].
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> inverseBindMatrices: aByteArray [
	inverseBindMatrices := aByteArray.
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> boneCount [
	^ self names size.
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> jointCount [
	^ self inverseBindMatrices size // 48.
]

{ #category : 'accessing' }
SkeletonSceneRudesheim >> indexOfBoneNamed: aString [
	|
		index
	|

	index :=
		self names
			indexOf:	aString.

	0 < index
		ifTrue:
		[
			^ index - 1.
		].

	NotFound
		signalFor:	aString.
]

{ #category : 'instance creation' }
SkeletonSceneRudesheim class >> names: aNameArray
parents: aParentByteArray
heads: aHeadByteArray
rotations: aRotationByteArray
jointSlots: aSlotByteArray
inverseBindMatrices: aMatrixByteArray [
	^ self new
		setNames:	aNameArray
		parents:	aParentByteArray
		heads:	aHeadByteArray
		rotations:	aRotationByteArray
		jointSlots:	aSlotByteArray
		inverseBindMatrices:	aMatrixByteArray;
		yourself.
]

{ #category : 'initialization' }
SkeletonSceneRudesheim >> setNames: aNameArray
parents: aParentByteArray
heads: aHeadByteArray
rotations: aRotationByteArray
jointSlots: aSlotByteArray
inverseBindMatrices: aMatrixByteArray [
	names := aNameArray.
	parents := aParentByteArray.
	heads := aHeadByteArray.
	rotations := aRotationByteArray.
	jointSlots := aSlotByteArray.
	inverseBindMatrices := aMatrixByteArray.
]

Class {
	#name : 'SkeletonConverterSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'sourceModel',
		'slotsByBone'
	],
	#category : 'Rudesheim-Scene-Import-Convert',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Convert'
}

{ #category : 'defaults' }
SkeletonConverterSceneRudesheim >> defaultSourceModel [
	^ self
		error:	'sourceModel is not set'.
]

{ #category : 'accessing' }
SkeletonConverterSceneRudesheim >> sourceModel [
	^ sourceModel
		ifNil:
		[
			sourceModel := self defaultSourceModel.
		].
]

{ #category : 'defaults' }
SkeletonConverterSceneRudesheim >> defaultSlotsByBone [
	^ Dictionary new.
]

{ #category : 'accessing' }
SkeletonConverterSceneRudesheim >> slotsByBone [
	^ slotsByBone
		ifNil:
		[
			slotsByBone := self defaultSlotsByBone.
		].
]

{ #category : 'converting' }
SkeletonConverterSceneRudesheim >> restOf: aSourceBoneSceneRudesheim [
	^ self class
		transformOf:	aSourceBoneSceneRudesheim rest
		by:	self sourceModel convention.
]

{ #category : 'converting' }
SkeletonConverterSceneRudesheim >> skeleton [
	^ Rudesheim Scene Skeleton
		fromConverter:	self.
]

{ #category : 'converting' }
SkeletonConverterSceneRudesheim class >> transformOf: anAffineSceneRudesheim
by: aConventionSceneRudesheim [
	|
		rotation
	|

	anAffineSceneRudesheim checkRigid.

	rotation :=
	(
		Rudesheim Scene Quaternion
			rotationOf:	anAffineSceneRudesheim
	)
		changedBy:	aConventionSceneRudesheim basis.

	^
	{
		aConventionSceneRudesheim conversion
			transformPoint:	anAffineSceneRudesheim translation.
		rotation
	}.
]

{ #category : 'instance creation' }
SkeletonConverterSceneRudesheim class >> sourceModel: aSourceModelSceneRudesheim
geometry: aGeometryConverterSceneRudesheim [
	^ self new
		setSourceModel:	aSourceModelSceneRudesheim
		geometry:	aGeometryConverterSceneRudesheim;
		yourself.
]

{ #category : 'initialization' }
SkeletonConverterSceneRudesheim >> setSourceModel: aSourceModelSceneRudesheim
geometry: aGeometryConverterSceneRudesheim [
	sourceModel := aSourceModelSceneRudesheim.
	slotsByBone := aGeometryConverterSceneRudesheim slotsByBone.
]

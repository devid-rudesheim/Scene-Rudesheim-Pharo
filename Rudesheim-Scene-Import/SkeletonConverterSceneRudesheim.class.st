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

{ #category : 'accessing' }
SkeletonConverterSceneRudesheim >> sourceModel: aSourceModelSceneRudesheim [
	sourceModel := aSourceModelSceneRudesheim.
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

{ #category : 'accessing' }
SkeletonConverterSceneRudesheim >> slotsByBone: aDictionary [
	slotsByBone := aDictionary.
]

{ #category : 'converting' }
SkeletonConverterSceneRudesheim >> restOf: aSourceBoneSceneRudesheim [
	^ self class
		transformOf:	aSourceBoneSceneRudesheim rest
		by:	self sourceModel convention.
]

{ #category : 'converting' }
SkeletonConverterSceneRudesheim >> skeleton [
	|
		bones
		rests
		parents
		slots
		inverses
		jointCount
	|

	bones := self sourceModel bones.

	rests :=
		bones
			collect:
			[ :each |
				self
					restOf:	each.
			].

	parents :=
		ByteArray
			new:	bones size * 4.

	slots :=
		ByteArray
			new:	bones size * 4.

	jointCount := self slotsByBone size.

	inverses :=
		Array
			new:	jointCount * 12.

	bones
		doWithIndex:
		[ :bone :index |
			|
				slot
			|

			parents
				signedLongAt:	( index - 1 ) * 4 + 1
				put:	bone parent.

			slot :=
				self slotsByBone
					at:	index - 1
					ifAbsent:
					[
						-1.
					].

			slots
				signedLongAt:	( index - 1 ) * 4 + 1
				put:	slot.

			-1 < slot
				ifTrue:
				[
					inverses
						replaceFrom:	slot * 12 + 1
						to:	( slot + 1 ) * 12
						with:
						(
							(
								rests
									at:	index
							) second
								asAffineWithTranslation:
								(
									rests
										at:	index
								) first
						) inverse rows.
				].
		].

	^ SkeletonSceneRudesheim new
		names:
		(
			bones
				collect:
				[ :each |
					each name.
				]
		);
		parents:	parents;
		heads:
		(
			BytesSceneRudesheim
				bytesOfFloats:
				(
					rests
						flatCollect:
						[ :each |
							each first.
						]
				)
		);
		rotations:
		(
			BytesSceneRudesheim
				bytesOfFloats:
				(
					rests
						flatCollect:
						[ :each |
							each second asArray.
						]
				)
		);
		jointSlots:	slots;
		inverseBindMatrices:
		(
			BytesSceneRudesheim
				bytesOfFloats:	inverses
		);
		yourself.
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
		QuaternionSceneRudesheim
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

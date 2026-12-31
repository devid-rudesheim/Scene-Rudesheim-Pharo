"
The motion of one bone as the difference from its rest pose, in the axes of the model. rotations: quaternion float32 x 4, translations: float32 x 3. Each holds one value per frame, or a single value when it never changes.
"
Class {
	#name : 'BoneTrackSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'boneName',
		'rotations',
		'translations'
	],
	#category : 'Rudesheim-Scene-Assets',
	#package : 'Rudesheim-Scene',
	#tag : 'Assets'
}

{ #category : 'defaults' }
BoneTrackSceneRudesheim >> defaultBoneName [
	^ ''.
]

{ #category : 'accessing' }
BoneTrackSceneRudesheim >> boneName [
	^ boneName
		ifNil:
		[
			boneName := self defaultBoneName.
		].
]

{ #category : 'accessing' }
BoneTrackSceneRudesheim >> boneName: aString [
	boneName := aString.
]

{ #category : 'defaults' }
BoneTrackSceneRudesheim >> defaultRotations [
	^ ByteArray new.
]

{ #category : 'accessing' }
BoneTrackSceneRudesheim >> rotations [
	^ rotations
		ifNil:
		[
			rotations := self defaultRotations.
		].
]

{ #category : 'accessing' }
BoneTrackSceneRudesheim >> rotations: aByteArray [
	rotations := aByteArray.
]

{ #category : 'defaults' }
BoneTrackSceneRudesheim >> defaultTranslations [
	^ ByteArray new.
]

{ #category : 'accessing' }
BoneTrackSceneRudesheim >> translations [
	^ translations
		ifNil:
		[
			translations := self defaultTranslations.
		].
]

{ #category : 'accessing' }
BoneTrackSceneRudesheim >> translations: aByteArray [
	translations := aByteArray.
]

{ #category : 'accessing' }
BoneTrackSceneRudesheim >> values: aByteArray
width: aWidthInteger
index: anIndexInteger [
	^ self class
		values:	aByteArray
		width:	aWidthInteger
		index:	anIndexInteger.
]

{ #category : 'accessing' }
BoneTrackSceneRudesheim class >> values: aByteArray
width: aWidthInteger
index: anIndexInteger [
	^ Rudesheim Scene Bytes
		floats:	aByteArray
		at:
		(
			anIndexInteger
				min:	aByteArray size // ( aWidthInteger * 4 ) - 1
		)
		size:	aWidthInteger.
]

{ #category : 'accessing' }
BoneTrackSceneRudesheim >> rotationAt: aPositionNumber [
	|
		index
		from
		to
		quaternionClass
	|

	"the stored keys are unit quaternions, and the interpolation normalizes its result"
	quaternionClass := Rudesheim Scene Quaternion.
	index := aPositionNumber floor.

	from :=
		self
			values:	self rotations
			width:	4
			index:	index.

	to :=
		self
			values:	self rotations
			width:	4
			index:	index + 1.

	^
	(
		quaternionClass
			x:	from first
			y:	from second
			z:	from third
			w:	from fourth
	)
		interpolatedTo:
		(
			quaternionClass
				x:	to first
				y:	to second
				z:	to third
				w:	to fourth
		)
		by:	aPositionNumber - index.
]

{ #category : 'accessing' }
BoneTrackSceneRudesheim >> translationAt: aPositionNumber [
	|
		index
	|

	index := aPositionNumber floor.

	^
	(
		self
			values:	self translations
			width:	3
			index:	index
	)
		with:
		(
			self
				values:	self translations
				width:	3
				index:	index + 1
		)
		collect:
		[ :from :to |
			from +
			(
				( ( to - from ) ) * ( aPositionNumber - index )
			).
		].
]

{ #category : 'instance creation' }
BoneTrackSceneRudesheim class >> boneName: aNameString
rotations: aRotationByteArray
translations: aTranslationByteArray [
	^ self new
		boneName:	aNameString;
		rotations:	aRotationByteArray;
		translations:	aTranslationByteArray;
		yourself.
]

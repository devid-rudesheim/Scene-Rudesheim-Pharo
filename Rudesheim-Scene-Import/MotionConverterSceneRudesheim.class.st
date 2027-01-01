"
Samples a source motion at its frame rate and stores the difference from the rest pose in the axes of the model. A translation is not scaled to the size of another skeleton.
"
Class {
	#name : 'MotionConverterSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'sourceMotion',
		'rests',
		'times'
	],
	#category : 'Rudesheim-Scene-Import-Convert',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Convert'
}

{ #category : 'defaults' }
MotionConverterSceneRudesheim >> defaultSourceMotion [
	^ self
		error:	'sourceMotion is not set'.
]

{ #category : 'accessing' }
MotionConverterSceneRudesheim >> sourceMotion [
	^ sourceMotion
		ifNil:
		[
			sourceMotion := self defaultSourceMotion.
		].
]

{ #category : 'defaults' }
MotionConverterSceneRudesheim >> defaultRests [
	^ self collectRests.
]

{ #category : 'accessing' }
MotionConverterSceneRudesheim >> rests [
	^ rests
		ifNil:
		[
			rests := self defaultRests.
		].
]

{ #category : 'accessing' }
MotionConverterSceneRudesheim >> rests: anArray [
	rests := anArray.
]

{ #category : 'defaults' }
MotionConverterSceneRudesheim >> defaultTimes [
	^ self collectTimes.
]

{ #category : 'accessing' }
MotionConverterSceneRudesheim >> times [
	^ times
		ifNil:
		[
			times := self defaultTimes.
		].
]

{ #category : 'accessing' }
MotionConverterSceneRudesheim >> times: anArray [
	times := anArray.
]

{ #category : 'instance creation' }
MotionConverterSceneRudesheim class >> convert: aSourceMotionSceneRudesheim [
	^ self new
		setSourceMotion:	aSourceMotionSceneRudesheim;
		motion.
]

{ #category : 'converting' }
MotionConverterSceneRudesheim >> transformOf: anAffineSceneRudesheim [
	^ Rudesheim Scene SkeletonConverter
		transformOf:	anAffineSceneRudesheim
		by:	self sourceMotion convention.
]

{ #category : 'converting' }
MotionConverterSceneRudesheim >> collectRests [
	^ self sourceMotion bones
		collect:
		[ :each |
			self
				transformOf:	each rest.
		].
]

{ #category : 'converting' }
MotionConverterSceneRudesheim >> collectTimes [
	|
		start
		length
		count
	|

	start := self sourceMotion startTime.
	length := self sourceMotion endTime - start.

	count :=
	( length * self sourceMotion frameRate - 0.001 ) ceiling
		max:	0.

	^
	(
		0
			to:	count
	) asArray
		collect:
		[ :each |
			start +
			(
				each / self sourceMotion frameRate
					min:	self sourceMotion endTime
			).
		].
]

{ #category : 'converting' }
MotionConverterSceneRudesheim >> differencesAt: aSecondsNumber [
	"per bone { rotation. translation } from the rest pose"
	|
		worlds
		rotations
		parents
		quaternionClass
	|

	quaternionClass := Rudesheim Scene Quaternion.

	worlds :=
	(
		self sourceMotion
			boneTransformsAt:	aSecondsNumber
	)
		collect:
		[ :each |
			self
				transformOf:	each.
		].

	rotations :=
		worlds
			with:	self rests
			collect:
			[ :world :rest |
				world second * rest second conjugate.
			].

	parents :=
		self sourceMotion bones
			collect:
			[ :each |
				each parent.
			].

	^
	(
		1
			to:	parents size
	) asArray
		collect:
		[ :each |
			|
				parent
				above
				position
				restPosition
				undo
			|

			parent :=
				parents
					at:	each.

			above := quaternionClass new.

			position :=
			(
				worlds
					at:	each
			) first.

			restPosition :=
			(
				self rests
					at:	each
			) first.

			-1 < parent
				ifTrue:
				[
					|
						row
					|

					row := parent + 1.

					above :=
						rotations
							at:	row.

					position :=
						position -
						(
							worlds
								at:	row
						) first.

					restPosition :=
						restPosition -
						(
							self rests
								at:	row
						) first.
				].

			undo := above conjugate.

			{
				undo *
				(
					rotations
						at:	each
				).
				(
					undo
						rotate:	position
				) - restPosition
			}.
		].
]

{ #category : 'converting' }
MotionConverterSceneRudesheim >> isSame: anArray
as: aReferenceArray [
	^ self class
		isSame:	anArray
		as:	aReferenceArray.
]

{ #category : 'testing' }
MotionConverterSceneRudesheim class >> isSame: anArray
as: aReferenceArray [
	^
	(
		anArray
			with:	aReferenceArray
			collect:
			[ :mine :theirs |
				( mine - theirs ) abs.
			]
	)
		allSatisfy:
		[ :each |
			each <= 1.0e-5.
		].
]

{ #category : 'converting' }
MotionConverterSceneRudesheim >> reduced: aFrameArray [
	"a single value when it never changes"
	(
		aFrameArray
			allSatisfy:
			[ :each |
				self
					isSame:	each
					as:	aFrameArray first.
			]
	)
		ifTrue:
		[
			^
			{
				aFrameArray first
			}.
		].

	^ aFrameArray.
]

{ #category : 'converting' }
MotionConverterSceneRudesheim >> bytesOfFrames: aFrameArray [
	^ Rudesheim Scene Bytes
		bytesOfFloats:
		(
			aFrameArray
				flatCollect:
				[ :each |
					each.
				]
		).
]

{ #category : 'converting' }
MotionConverterSceneRudesheim >> continuousRotations: aQuaternionArray [
	"each on the side of the one before, so that they can be interpolated"
	|
		previous
	|

	previous := Rudesheim Scene Quaternion new.

	^ aQuaternionArray
		collect:
		[ :each |
			previous :=
				each
					alignedTo:	previous.

			previous asArray.
		].
]

{ #category : 'testing' }
MotionConverterSceneRudesheim >> isAtRest: aRotationFrameArray
translations: aTranslationFrameArray [
	1 < aRotationFrameArray size
		ifTrue:
		[
			^ false.
		].

	1 < aTranslationFrameArray size
		ifTrue:
		[
			^ false.
		].

	(
		self
			isSame:	aRotationFrameArray first
			as:	#( 0 0 0 1 )
	)
		ifFalse:
		[
			^ false.
		].

	^ self
		isSame:	aTranslationFrameArray first
		as:	#( 0 0 0 ).
]

{ #category : 'converting' }
MotionConverterSceneRudesheim >> boneTracks: aFrameArray [
	|
		channels
		tracks
		boneTrackClass
	|

	boneTrackClass := Rudesheim Scene BoneTrack.

	channels :=
		self sourceMotion bones asArray
			collectWithIndex:
			[ :bone :index |
				{
					bone name.
					self
						reduced:
						(
							self
								continuousRotations:
								(
									aFrameArray
										collect:
										[ :each |
											(
												each
													at:	index
											) first.
										]
								)
						).
					self
						reduced:
						(
							aFrameArray
								collect:
								[ :each |
									(
										each
											at:	index
									) second.
								]
						)
				}.
			].

	tracks :=
		channels
			select:
			[ :each |
				(
					self
						isAtRest:	each second
						translations:	each third
				) not.
			]
			thenCollect:
			[ :each |
				boneTrackClass
					boneName:	each first
					rotations:
					(
						self
							bytesOfFrames:	each second
					)
					translations:
					(
						self
							bytesOfFrames:	each third
					).
			].

	(
		tracks
			collect:
			[ :each |
				each boneName.
			]
	) asSet size = tracks size
		ifFalse:
		[
			self
				error:	'two moving bones have the same name'.
		].

	^ tracks.
]

{ #category : 'converting' }
MotionConverterSceneRudesheim >> morphTracks [
	|
		frames
		morphTrackClass
	|

	morphTrackClass := Rudesheim Scene MorphTrack.

	frames :=
		self times
			collect:
			[ :each |
				self sourceMotion
					morphWeightsAt:	each.
			].

	^
	(
		frames first keys asArray sorted
			collect:
			[ :name |
				{
					name.
					self
						reduced:
						(
							frames
								collect:
								[ :each |
									{
										each
											at:	name
									}.
								]
						)
				}.
			]
	)
		select:
		[ :each |
			each second
				anySatisfy:
				[ :weights |
					(
						self
							isSame:	weights
							as:	#( 0 )
					) not.
				].
		]
		thenCollect:
		[ :each |
			morphTrackClass
				morphName:	each first
				weights:
				(
					self
						bytesOfFrames:	each second
				).
		].
]

{ #category : 'converting' }
MotionConverterSceneRudesheim >> motion [
	^ Rudesheim Scene Motion
		fromConverter:	self.
]

{ #category : 'initialization' }
MotionConverterSceneRudesheim >> setSourceMotion: aSourceMotionSceneRudesheim [
	sourceMotion := aSourceMotionSceneRudesheim.
]

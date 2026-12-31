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

{ #category : 'accessing' }
MotionConverterSceneRudesheim >> sourceMotion: aSourceMotionSceneRudesheim [
	sourceMotion := aSourceMotionSceneRudesheim.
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
		sourceMotion:	aSourceMotionSceneRudesheim;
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
					above :=
						rotations
							at:	parent + 1.

					position :=
						position -
						(
							worlds
								at:	parent + 1
						) first.

					restPosition :=
						restPosition -
						(
							self rests
								at:	parent + 1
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
	anArray
		with:	aReferenceArray
		do:
		[ :mine :theirs |
			1.0e-5 < ( mine - theirs ) abs
				ifTrue:
				[
					^ false.
				].
		].

	^ true.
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
		tracks
		boneTrackClass
	|

	boneTrackClass := Rudesheim Scene BoneTrack.
	tracks := OrderedCollection new.

	self sourceMotion bones
		doWithIndex:
		[ :bone :index |
			|
				rotations
				translations
			|

			rotations :=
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

			translations :=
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
					).

			(
				self
					isAtRest:	rotations
					translations:	translations
			)
				ifFalse:
				[
					tracks
						add:
						(
							boneTrackClass new
								boneName:	bone name;
								rotations:
								(
									self
										bytesOfFrames:	rotations
								);
								translations:
								(
									self
										bytesOfFrames:	translations
								);
								yourself
						).
				].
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
			Error
				signal:	'two moving bones have the same name'.
		].

	^ tracks asArray.
]

{ #category : 'converting' }
MotionConverterSceneRudesheim >> morphTracks [
	|
		frames
		tracks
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

	tracks := OrderedCollection new.

	frames first keys asArray sorted
		do:
		[ :name |
			|
				weights
			|

			weights :=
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
					).

			(
				weights
					anySatisfy:
					[ :each |
						(
							self
								isSame:	each
								as:	#( 0 )
						) not.
					]
			)
				ifTrue:
				[
					tracks
						add:
						(
							morphTrackClass new
								morphName:	name;
								weights:
								(
									self
										bytesOfFrames:	weights
								);
								yourself
						).
				].
		].

	^ tracks asArray.
]

{ #category : 'converting' }
MotionConverterSceneRudesheim >> motion [
	^ Rudesheim Scene Motion new
		name:	self sourceMotion name;
		source:	self sourceMotion source;
		license:	self sourceMotion license;
		contentHash:	self sourceMotion contentHash;
		frameRate:	self sourceMotion frameRate;
		frameCount:	self times size;
		isLooping:	self sourceMotion isLooping;
		boneTracks:
		(
			self
				boneTracks:
				(
					self times
						collect:
						[ :each |
							self
								differencesAt:	each.
						]
				)
		);
		morphTracks:	self morphTracks;
		yourself.
]

"
A VMD motion on the rig of one model. Each sample solves append and inverse kinematics, so that the stored motion needs neither.
"
Class {
	#name : 'SourceMotionSceneVmdRudesheim',
	#superclass : 'SourceMotionSceneRudesheim',
	#instVars : [
		'document',
		'rig',
		'boneNames',
		'morphNames',
		'order'
	],
	#category : 'Rudesheim-SceneVmd-Reading',
	#package : 'Rudesheim-SceneVmd',
	#tag : 'Reading'
}

{ #category : 'defaults' }
SourceMotionSceneVmdRudesheim >> defaultDocument [
	^ self
		error:	'document is not set'.
]

{ #category : 'accessing' }
SourceMotionSceneVmdRudesheim >> document [
	^ document
		ifNil:
		[
			document := self defaultDocument.
		].
]

{ #category : 'accessing' }
SourceMotionSceneVmdRudesheim >> document: aDocumentSceneVmdRudesheim [
	document := aDocumentSceneVmdRudesheim.
]

{ #category : 'defaults' }
SourceMotionSceneVmdRudesheim >> defaultRig [
	^ self
		error:	'rig is not set'.
]

{ #category : 'accessing' }
SourceMotionSceneVmdRudesheim >> rig [
	^ rig
		ifNil:
		[
			rig := self defaultRig.
		].
]

{ #category : 'accessing' }
SourceMotionSceneVmdRudesheim >> rig: aRigSceneVmdRudesheim [
	rig := aRigSceneVmdRudesheim.
]

{ #category : 'defaults' }
SourceMotionSceneVmdRudesheim >> defaultBoneNames [
	^ self collectBoneNames.
]

{ #category : 'accessing' }
SourceMotionSceneVmdRudesheim >> boneNames [
	^ boneNames
		ifNil:
		[
			boneNames := self defaultBoneNames.
		].
]

{ #category : 'accessing' }
SourceMotionSceneVmdRudesheim >> boneNames: anArray [
	boneNames := anArray.
]

{ #category : 'defaults' }
SourceMotionSceneVmdRudesheim >> defaultMorphNames [
	^ self collectMorphNames.
]

{ #category : 'accessing' }
SourceMotionSceneVmdRudesheim >> morphNames [
	^ morphNames
		ifNil:
		[
			morphNames := self defaultMorphNames.
		].
]

{ #category : 'accessing' }
SourceMotionSceneVmdRudesheim >> morphNames: aDictionary [
	morphNames := aDictionary.
]

{ #category : 'instance creation' }
SourceMotionSceneVmdRudesheim class >> on: aDocumentSceneVmdRudesheim
rig: aRigSceneVmdRudesheim [
	^ self new
		document:	aDocumentSceneVmdRudesheim;
		rig:	aRigSceneVmdRudesheim;
		bones:	aRigSceneVmdRudesheim bones;
		convention:	aRigSceneVmdRudesheim convention;
		yourself.
]

{ #category : 'private' }
SourceMotionSceneVmdRudesheim >> frameNameOf: aString
length: aLengthInteger [
	"the name as a VMD file holds it: Shift-JIS cut to the length of the field"
	|
		bytes
	|

	bytes :=
		Rudesheim Scene Vmd ShiftJis
			encode:	aString.

	^ bytes
		first:
		(
			bytes size
				min:	aLengthInteger
		).
]

{ #category : 'private' }
SourceMotionSceneVmdRudesheim >> collectBoneNames [
	^ self rig bones
		collect:
		[ :each |
			self
				frameNameOf:	each name
				length:	15.
		].
]

{ #category : 'private' }
SourceMotionSceneVmdRudesheim >> collectMorphNames [
	"name in the VMD file -> name in the model. Reversed, so that the first of two names sharing a frame name wins."
	^
	(
		self rig morphNames asArray reversed
			collect:
			[ :each |
				(
					self
						frameNameOf:	each
						length:	15
				) -> each.
			]
	) asDictionary.
]

{ #category : 'testing' }
SourceMotionSceneVmdRudesheim >> checkMovesTheRig [
	(
		self boneNames
			anySatisfy:
			[ :each |
				self document boneKeys
					includesKey:	each.
			]
	)
		ifTrue:
		[
			^ self.
		].

	(
		self morphNames keys
			anySatisfy:
			[ :each |
				self document morphKeys
					includesKey:	each.
			]
	)
		ifTrue:
		[
			^ self.
		].

	Error
		signal:	'the motion names no bone and no morph of the model'.
]

{ #category : 'accessing' }
SourceMotionSceneVmdRudesheim >> startTime [
	^ 0.
]

{ #category : 'accessing' }
SourceMotionSceneVmdRudesheim >> endTime [
	^ self document lastFrame / 30.
]

{ #category : 'sampling' }
SourceMotionSceneVmdRudesheim >> pose: aPoseSceneVmdRudesheim
bone: anIndexInteger
keys: aKeysSceneVmdRudesheim
at: aFrameNumber [
	|
		index
		from
		to
		fraction
		eased
	|

	index :=
		aKeysSceneVmdRudesheim
			indexAt:	aFrameNumber.

	from :=
		aKeysSceneVmdRudesheim keys
			at:
			(
				index
					max:	1
			).

	to :=
		aKeysSceneVmdRudesheim keys
			at:
			(
				index + 1
					min:	aKeysSceneVmdRudesheim keys size
			).

	fraction := 0.

	from frame < to frame
		ifTrue:
		[
			fraction :=
			(
				( ( aFrameNumber - from frame ) ) / ( to frame - from frame )
					max:	0
			)
				min:	1.
		].

	eased :=
		to curves
			collect:
			[ :each |
				each
					valueAt:	fraction.
			].

	aPoseSceneVmdRudesheim translations
		at:	anIndexInteger
		put:
		(
			#( 1 2 3 )
				collect:
				[ :each |
					(
						from position
							at:	each
					) +
					(
						(
							(
								to position
									at:	each
							) -
							(
								from position
									at:	each
							)
						) *
						(
							eased
								at:	each
						)
					).
				]
		).

	aPoseSceneVmdRudesheim rotations
		at:	anIndexInteger
		put:
		(
			from rotation
				sphericallyInterpolatedTo:	to rotation
				by:	eased fourth
		).
]

{ #category : 'testing' }
SourceMotionSceneVmdRudesheim >> isEnabled: anIndexInteger
at: aFrameNumber [
	|
		keys
		index
	|

	keys :=
		self document switchKeys
			at:
			(
				self
					frameNameOf:
					(
						self bones
							at:	anIndexInteger
					) name
					length:	20
			)
			ifAbsent:
			[
				^ true.
			].

	index :=
		keys
			indexAt:	aFrameNumber.

	index = 0
		ifTrue:
		[
			^ true.
		].

	^
	(
		keys keys
			at:	index
	) isEnabled.
]

{ #category : 'sampling' }
SourceMotionSceneVmdRudesheim >> boneTransformsAt: aSecondsNumber [
	|
		frame
		pose
	|

	frame := aSecondsNumber * 30.

	pose :=
		Rudesheim Scene Vmd Pose
			on:	self bones.

	pose
		order:	self order.

	self boneNames
		doWithIndex:
		[ :each :index |
			self document boneKeys
				at:	each
				ifPresent:
				[ :keys |
					self
						pose:	pose
						bone:	index
						keys:	keys
						at:	frame.
				].

			(
				self
					isEnabled:	index
					at:	frame
			)
				ifFalse:
				[
					pose disabled
						add:	index - 1.
				].
		].

	^ pose worlds.
]

{ #category : 'sampling' }
SourceMotionSceneVmdRudesheim >> weightOf: aKeysSceneVmdRudesheim
at: aFrameNumber [
	|
		index
		from
		to
	|

	index :=
		aKeysSceneVmdRudesheim
			indexAt:	aFrameNumber.

	from :=
		aKeysSceneVmdRudesheim keys
			at:
			(
				index
					max:	1
			).

	to :=
		aKeysSceneVmdRudesheim keys
			at:
			(
				index + 1
					min:	aKeysSceneVmdRudesheim keys size
			).

	to frame <= from frame
		ifTrue:
		[
			^ from weight.
		].

	^ from weight +
	(
		( ( to weight - from weight ) ) *
		(
			(
				( ( aFrameNumber - from frame ) ) / ( to frame - from frame )
					max:	0
			)
				min:	1
		)
	).
]

{ #category : 'sampling' }
SourceMotionSceneVmdRudesheim >> morphWeightsAt: aSecondsNumber [
	^
	(
		(
			self document morphKeys keys asArray
				select:
				[ :each |
					self morphNames
						includesKey:	each.
				]
		)
			collect:
			[ :each |
				(
					self morphNames
						at:	each
				) ->
				(
					self
						weightOf:
						(
							self document morphKeys
								at:	each
						)
						at:	aSecondsNumber * 30
				).
			]
	) asDictionary.
]

{ #category : 'defaults' }
SourceMotionSceneVmdRudesheim >> defaultOrder [
	^
	(
		Rudesheim Scene Vmd Pose
			on:	self bones
	) order.
]

{ #category : 'accessing' }
SourceMotionSceneVmdRudesheim >> order [
	^ order
		ifNil:
		[
			order := self defaultOrder.
		].
]

{ #category : 'accessing' }
SourceMotionSceneVmdRudesheim >> order: anArray [
	order := anArray.
]

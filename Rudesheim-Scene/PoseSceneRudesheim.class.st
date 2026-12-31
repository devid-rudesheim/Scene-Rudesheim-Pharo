"
Poses a skeleton with a motion. Bones without a track keep their rest pose; tracks of bones the skeleton does not have are not used.
"
Class {
	#name : 'PoseSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'skeleton',
		'motion',
		'tracksByName',
		'heads'
	],
	#category : 'Rudesheim-Scene-Playback',
	#package : 'Rudesheim-Scene',
	#tag : 'Playback'
}

{ #category : 'defaults' }
PoseSceneRudesheim >> defaultSkeleton [
	^ self
		error:	'skeleton is not set'.
]

{ #category : 'accessing' }
PoseSceneRudesheim >> skeleton [
	^ skeleton
		ifNil:
		[
			skeleton := self defaultSkeleton.
		].
]

{ #category : 'accessing' }
PoseSceneRudesheim >> skeleton: aSkeletonSceneRudesheim [
	skeleton := aSkeletonSceneRudesheim.
]

{ #category : 'defaults' }
PoseSceneRudesheim >> defaultMotion [
	^ self
		error:	'motion is not set'.
]

{ #category : 'accessing' }
PoseSceneRudesheim >> motion [
	^ motion
		ifNil:
		[
			motion := self defaultMotion.
		].
]

{ #category : 'accessing' }
PoseSceneRudesheim >> motion: aMotionSceneRudesheim [
	motion := aMotionSceneRudesheim.
]

{ #category : 'defaults' }
PoseSceneRudesheim >> defaultTracksByName [
	^ self collectTracksByName.
]

{ #category : 'accessing' }
PoseSceneRudesheim >> tracksByName [
	^ tracksByName
		ifNil:
		[
			tracksByName := self defaultTracksByName.
		].
]

{ #category : 'accessing' }
PoseSceneRudesheim >> tracksByName: aDictionary [
	tracksByName := aDictionary.
]

{ #category : 'instance creation' }
PoseSceneRudesheim class >> skeleton: aSkeletonSceneRudesheim
motion: aMotionSceneRudesheim [
	^ self new
		skeleton:	aSkeletonSceneRudesheim;
		motion:	aMotionSceneRudesheim;
		yourself.
]

{ #category : 'accessing' }
PoseSceneRudesheim >> collectTracksByName [
	|
		tracks
	|

	tracks := Dictionary new.

	self motion boneTracks
		do:
		[ :each |
			tracks
				at:	each boneName
				put:	each.
		].

	^ tracks.
]

{ #category : 'accessing' }
PoseSceneRudesheim >> headOfBone: aBoneInteger [
	^ self heads
		at:	aBoneInteger + 1.
]

{ #category : 'posing' }
PoseSceneRudesheim >> differenceOfBone: aBoneInteger
at: aPositionNumber [
	|
		track
	|

	track :=
		self tracksByName
			at:
			(
				self skeleton names
					at:	aBoneInteger + 1
			)
			ifAbsent:
			[
				^
				{
					Rudesheim Scene Quaternion new.
					#( 0 0 0 )
				}.
			].

	^
	{
		track
			rotationAt:	aPositionNumber.
		track
			translationAt:	aPositionNumber
	}.
]

{ #category : 'posing' }
PoseSceneRudesheim >> worldOfBone: aBoneInteger
at: aPositionNumber
into: aWorldDictionary [
	"rotation from the rest pose and position of the head, both in model space"
	^ aWorldDictionary
		at:	aBoneInteger
		ifAbsent:
		[
			|
				parent
				above
				parentHead
				difference
				world
			|

			parent :=
				self skeleton parents
					signedLongAt:	aBoneInteger * 4 + 1.

			above :=
			{
				Rudesheim Scene Quaternion new.
				#( 0 0 0 )
			}.

			parentHead := #( 0 0 0 ).

			-1 < parent
				ifTrue:
				[
					above :=
						self
							worldOfBone:	parent
							at:	aPositionNumber
							into:	aWorldDictionary.

					parentHead :=
						self
							headOfBone:	parent.
				].

			difference :=
				self
					differenceOfBone:	aBoneInteger
					at:	aPositionNumber.

			world :=
			{
				( above first * difference first ).
				above second +
				(
					above first
						rotate:
						(
							self
								headOfBone:	aBoneInteger
						) - parentHead + difference second
				)
			}.

			aWorldDictionary
				at:	aBoneInteger
				put:	world.

			world.
		].
]

{ #category : 'posing' }
PoseSceneRudesheim >> paletteAt: aSecondsNumber [
	|
		position
		worlds
		palette
	|

	position :=
		self motion
			framePositionAt:	aSecondsNumber.

	worlds := Dictionary new.

	palette :=
		Array
			new:	self skeleton jointCount * 12.

	0
		to:	self skeleton boneCount - 1
		do:
		[ :each |
			|
				slot
				world
				head
				moved
			|

			slot :=
				self skeleton jointSlots
					signedLongAt:	each * 4 + 1.

			-1 < slot
				ifTrue:
				[
					world :=
						self
							worldOfBone:	each
							at:	position
							into:	worlds.

					head :=
						self
							headOfBone:	each.

					moved :=
						world second -
						(
							world first
								rotate:	head
						).

					palette
						replaceFrom:	slot * 12 + 1
						to:	( slot + 1 ) * 12
						with:
						(
							world first
								asAffineWithTranslation:	moved
						) rows.
				].
		].

	^ Rudesheim Scene Bytes
		bytesOfFloats:	palette.
]

{ #category : 'defaults' }
PoseSceneRudesheim >> defaultHeads [
	^ self collectHeads.
]

{ #category : 'accessing' }
PoseSceneRudesheim >> heads [
	^ heads
		ifNil:
		[
			heads := self defaultHeads.
		].
]

{ #category : 'accessing' }
PoseSceneRudesheim >> heads: anArray [
	heads := anArray.
]

{ #category : 'accessing' }
PoseSceneRudesheim >> collectHeads [
	"decoded once: every frame reads each head several times"
	|
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.

	^
	(
		0
			to:	self skeleton boneCount - 1
	) asArray
		collect:
		[ :each |
			bytesClass
				floats:	self skeleton heads
				at:	each
				size:	3.
		].
]

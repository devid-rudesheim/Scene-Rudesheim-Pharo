"
Reads the rigid bodies and joints that follow the morphs and the display frames, in file coordinates.
"
Class {
	#name : 'PhysicsReaderScenePmxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'pmxReader'
	],
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'defaults' }
PhysicsReaderScenePmxRudesheim >> defaultPmxReader [
	^ self
		error:	'pmxReader is not set'.
]

{ #category : 'accessing' }
PhysicsReaderScenePmxRudesheim >> pmxReader [
	^ pmxReader
		ifNil:
		[
			pmxReader := self defaultPmxReader.
		].
]

{ #category : 'instance creation' }
PhysicsReaderScenePmxRudesheim class >> on: aMikuSurfPmxReader [
	^ self new
		setPmxReader:	aMikuSurfPmxReader;
		yourself.
]

{ #category : 'accessing' }
PhysicsReaderScenePmxRudesheim >> bytes [
	^ self pmxReader byteReader.
]

{ #category : 'reading' }
PhysicsReaderScenePmxRudesheim >> skipDisplayFrames [
	(
		self bytes
			nextSigned:	4
	)
		timesRepeat:
		[
			self bytes nextText.
			self bytes nextText.

			self bytes
				skip:	1.

			(
				self bytes
					nextSigned:	4
			)
				timesRepeat:
				[
					|
						size
					|

					size := self pmxReader morphIndexSize.

					0 =
					(
						self bytes
							nextUnsigned:	1
					)
						ifTrue:
						[
							size := self pmxReader boneIndexSize.
						].

					self bytes
						skip:	size.
				].
		].
]

{ #category : 'reading' }
PhysicsReaderScenePmxRudesheim >> nextQuaternion [
	|
		angles
		about
	|

	angles :=
		self bytes
			nextFloats:	3.

	about :=
	[ :axis :angle |
		|
			half
		|

		half := angle / 2.

		Rudesheim Scene Quaternion
			normalized:
			(
				axis
					collect:
					[ :each |
						each * half sin.
					]
			) ,
			{
				half cos
			}.
	].

	^
	(
		(
			(
				about
					value:	#( 0 1 0 )
					value:	angles second
			) *
			(
				about
					value:	#( 1 0 0 )
					value:	angles first
			)
		) *
		(
			about
				value:	#( 0 0 1 )
				value:	angles third
		)
	) asArray.
]

{ #category : 'reading' }
PhysicsReaderScenePmxRudesheim >> readBodies [
	|
		count
		bodies
		bytesClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.

	count :=
		self bytes
			nextSigned:	4.

	bodies :=
		sceneNamespace BodiesPhysics
			count:	count.

	0
		to:	count - 1
		do:
		[ :index |
			|
				row
				offset
			|

			row := index + 1.
			offset := index * 4.

			bodies names
				at:	row
				put:	self bytes nextText.

			self bytes nextText.

			bodies bones
				signedLongAt:	offset + 1
				put:
				(
					self bytes
						nextSigned:	self pmxReader boneIndexSize
				).

			bodies groups
				at:	row
				put:
				(
					self bytes
						nextUnsigned:	1
				).

			bodies masks
				unsignedShortAt:	index * 2 + 1
				put:
				(
					self bytes
						nextUnsigned:	2
				).

			bodies shapes
				at:	row
				put:
				(
					self bytes
						nextUnsigned:	1
				).

			{
				bodies sizes.
				bodies positions
			}
				do:
				[ :each |
					bytesClass
						floats:	each
						at:	index
						put:
						(
							self bytes
								nextFloats:	3
						).
				].

			bytesClass
				floats:	bodies rotations
				at:	index
				put:	self nextQuaternion.

			{
				bodies masses.
				bodies linearDampings.
				bodies angularDampings.
				bodies restitutions.
				bodies frictions
			}
				do:
				[ :each |
					each
						float32AtOffset:	offset
						put:	self bytes nextFloat.
				].

			bodies modes
				at:	row
				put:
				(
					self bytes
						nextUnsigned:	1
				).
		].

	^ bodies.
]

{ #category : 'reading' }
PhysicsReaderScenePmxRudesheim >> readJoints: aBodyIndexSizeInteger [
	|
		count
		joints
		bytesClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.

	count :=
		self bytes
			nextSigned:	4.

	joints :=
		sceneNamespace JointsPhysics
			count:	count.

	0
		to:	count - 1
		do:
		[ :index |
			|
				row
			|

			row := index + 1.

			joints names
				at:	row
				put:	self bytes nextText.

			self bytes nextText.

			joints types
				at:	row
				put:
				(
					self bytes
						nextUnsigned:	1
				).

			{
				joints bodiesA.
				joints bodiesB
			}
				do:
				[ :each |
					each
						signedLongAt:	index * 4 + 1
						put:
						(
							self bytes
								nextSigned:	aBodyIndexSizeInteger
						).
				].

			bytesClass
				floats:	joints positions
				at:	index
				put:
				(
					self bytes
						nextFloats:	3
				).

			bytesClass
				floats:	joints rotations
				at:	index
				put:	self nextQuaternion.

			{
				joints translationLower.
				joints translationUpper.
				joints rotationLower.
				joints rotationUpper.
				joints translationSprings.
				joints rotationSprings
			}
				do:
				[ :each |
					bytesClass
						floats:	each
						at:	index
						put:
						(
							self bytes
								nextFloats:	3
						).
				].
		].

	^ joints.
]

{ #category : 'reading' }
PhysicsReaderScenePmxRudesheim >> readInto: aSourceModelSceneRudesheim [
	|
		bodyIndexSize
	|

	bodyIndexSize :=
		self bytes bytes
			at:	17.

	self skipDisplayFrames.

	aSourceModelSceneRudesheim
		bodies:	self readBodies.

	aSourceModelSceneRudesheim
		joints:
		(
			self
				readJoints:	bodyIndexSize
		).

	self bytes position = self bytes bytes size
		ifFalse:
		[
			Error
				signal:	'bytes are left after the joints'.
		].
]

{ #category : 'initialization' }
PhysicsReaderScenePmxRudesheim >> setPmxReader: aMikuSurfPmxReader [
	pmxReader := aMikuSurfPmxReader.
]

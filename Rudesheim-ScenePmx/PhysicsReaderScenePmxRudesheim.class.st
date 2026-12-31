"
Reads the rigid bodies and joints that follow the morphs and the display frames, in file coordinates.
"
Class {
	#name : 'PhysicsReaderScenePmxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'pmxReader'
	],
	#category : 'Rudesheim-ScenePmx-Reading',
	#package : 'Rudesheim-ScenePmx',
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

{ #category : 'accessing' }
PhysicsReaderScenePmxRudesheim >> pmxReader: aMikuSurfPmxReader [
	pmxReader := aMikuSurfPmxReader.
]

{ #category : 'instance creation' }
PhysicsReaderScenePmxRudesheim class >> on: aMikuSurfPmxReader [
	^ self new
		pmxReader:	aMikuSurfPmxReader;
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
		Rudesheim Scene Quaternion
			normalized:
			(
				axis
					collect:
					[ :each |
						each * ( angle / 2 ) sin.
					]
			) ,
			{
				( angle / 2 ) cos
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
		names
		bones
		small
		masks
		vectors
		rotations
		factors
		bytesClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.

	count :=
		self bytes
			nextSigned:	4.

	names :=
		Array
			new:	count.

	bones :=
		ByteArray
			new:	count * 4.

	small :=
	(
		1
			to:	3
	)
		collect:
		[ :each |
			ByteArray
				new:	count.
		].

	masks :=
		ByteArray
			new:	count * 2.

	vectors :=
	(
		1
			to:	2
	)
		collect:
		[ :each |
			ByteArray
				new:	count * 12.
		].

	rotations :=
		ByteArray
			new:	count * 16.

	factors :=
	(
		1
			to:	5
	)
		collect:
		[ :each |
			ByteArray
				new:	count * 4.
		].

	0
		to:	count - 1
		do:
		[ :index |
			names
				at:	index + 1
				put:	self bytes nextText.

			self bytes nextText.

			bones
				signedLongAt:	index * 4 + 1
				put:
				(
					self bytes
						nextSigned:	self pmxReader boneIndexSize
				).

			small first
				at:	index + 1
				put:
				(
					self bytes
						nextUnsigned:	1
				).

			masks
				unsignedShortAt:	index * 2 + 1
				put:
				(
					self bytes
						nextUnsigned:	2
				).

			small second
				at:	index + 1
				put:
				(
					self bytes
						nextUnsigned:	1
				).

			vectors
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
				floats:	rotations
				at:	index
				put:	self nextQuaternion.

			factors
				do:
				[ :each |
					each
						float32AtOffset:	index * 4
						put:	self bytes nextFloat.
				].

			small third
				at:	index + 1
				put:
				(
					self bytes
						nextUnsigned:	1
				).
		].

	^ sceneNamespace BodiesPhysics new
		names:	names;
		bones:	bones;
		groups:	small first;
		masks:	masks;
		shapes:	small second;
		sizes:	vectors first;
		positions:	vectors second;
		rotations:	rotations;
		masses:	factors first;
		linearDampings:	factors second;
		angularDampings:	factors third;
		restitutions:	factors fourth;
		frictions:	factors fifth;
		modes:	small third;
		yourself.
]

{ #category : 'reading' }
PhysicsReaderScenePmxRudesheim >> readJoints: aBodyIndexSizeInteger [
	|
		count
		names
		types
		ends
		positions
		rotations
		vectors
		bytesClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.

	count :=
		self bytes
			nextSigned:	4.

	names :=
		Array
			new:	count.

	types :=
		ByteArray
			new:	count.

	ends :=
	(
		1
			to:	2
	)
		collect:
		[ :each |
			ByteArray
				new:	count * 4.
		].

	positions :=
		ByteArray
			new:	count * 12.

	rotations :=
		ByteArray
			new:	count * 16.

	vectors :=
	(
		1
			to:	6
	)
		collect:
		[ :each |
			ByteArray
				new:	count * 12.
		].

	0
		to:	count - 1
		do:
		[ :index |
			names
				at:	index + 1
				put:	self bytes nextText.

			self bytes nextText.

			types
				at:	index + 1
				put:
				(
					self bytes
						nextUnsigned:	1
				).

			ends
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
				floats:	positions
				at:	index
				put:
				(
					self bytes
						nextFloats:	3
				).

			bytesClass
				floats:	rotations
				at:	index
				put:	self nextQuaternion.

			vectors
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

	^ sceneNamespace JointsPhysics new
		names:	names;
		types:	types;
		bodiesA:	ends first;
		bodiesB:	ends second;
		positions:	positions;
		rotations:	rotations;
		translationLower:
		(
			vectors
				at:	1
		);
		translationUpper:
		(
			vectors
				at:	2
		);
		rotationLower:
		(
			vectors
				at:	3
		);
		rotationUpper:
		(
			vectors
				at:	4
		);
		translationSprings:
		(
			vectors
				at:	5
		);
		rotationSprings:
		(
			vectors
				at:	6
		);
		yourself.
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

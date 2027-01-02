"
Reads the rigid bodies and joints that follow the morphs and the display frames, in file coordinates.
"
Class {
	#name : 'PhysicsReaderScenePmxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'document',
		'bodies',
		'joints'
	],
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'instance creation' }
PhysicsReaderScenePmxRudesheim class >> on: aDocumentScenePmxRudesheim [
	^ self new
		setDocument:	aDocumentScenePmxRudesheim;
		yourself.
]

{ #category : 'defaults' }
PhysicsReaderScenePmxRudesheim >> defaultDocument [
	^ self
		error:	'document is not set'.
]

{ #category : 'accessing' }
PhysicsReaderScenePmxRudesheim >> document [
	^ document
		ifNil:
		[
			document := self defaultDocument.
		].
]

{ #category : 'defaults' }
PhysicsReaderScenePmxRudesheim >> defaultBodies [
	^ self
		error:	'bodies is not set'.
]

{ #category : 'accessing' }
PhysicsReaderScenePmxRudesheim >> bodies [
	^ bodies
		ifNil:
		[
			bodies := self defaultBodies.
		].
]

{ #category : 'defaults' }
PhysicsReaderScenePmxRudesheim >> defaultJoints [
	^ self
		error:	'joints is not set'.
]

{ #category : 'accessing' }
PhysicsReaderScenePmxRudesheim >> joints [
	^ joints
		ifNil:
		[
			joints := self defaultJoints.
		].
]

{ #category : 'initialization' }
PhysicsReaderScenePmxRudesheim >> setDocument: aDocumentScenePmxRudesheim [
	document := aDocumentScenePmxRudesheim.
	self read.
]

{ #category : 'reading' }
PhysicsReaderScenePmxRudesheim >> read [
	self skipDisplayFrames.
	bodies := self readBodies.
	joints := self readJoints.

	self document isAtEnd
		ifFalse:
		[
			self
				error:	'bytes are left after the joints'.
		].
]

{ #category : 'reading' }
PhysicsReaderScenePmxRudesheim >> skipDisplayFrames [
	(
		self document
			nextSigned:	4
	)
		timesRepeat:
		[
			self document nextText.
			self document nextText.

			self document
				skip:	1.

			(
				self document
					nextSigned:	4
			)
				timesRepeat:
				[
					|
						size
					|

					size := self document morphIndexSize.

					0 =
					(
						self document
							nextUnsigned:	1
					)
						ifTrue:
						[
							size := self document boneIndexSize.
						].

					self document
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
		self document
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
		self document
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
				put:	self document nextText.

			self document nextText.

			bodies bones
				signedLongAt:	offset + 1
				put:
				(
					self document
						nextSigned:	self document boneIndexSize
				).

			bodies groups
				at:	row
				put:
				(
					self document
						nextUnsigned:	1
				).

			bodies masks
				unsignedShortAt:	index * 2 + 1
				put:
				(
					self document
						nextUnsigned:	2
				).

			bodies shapes
				at:	row
				put:
				(
					self document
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
							self document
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
						put:	self document nextFloat.
				].

			bodies modes
				at:	row
				put:
				(
					self document
						nextUnsigned:	1
				).
		].

	^ bodies.
]

{ #category : 'reading' }
PhysicsReaderScenePmxRudesheim >> readJoints [
	|
		count
		joints
		bytesClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.

	count :=
		self document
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
				put:	self document nextText.

			self document nextText.

			joints types
				at:	row
				put:
				(
					self document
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
							self document
								nextSigned:	self document rigidBodyIndexSize
						).
				].

			bytesClass
				floats:	joints positions
				at:	index
				put:
				(
					self document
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
							self document
								nextFloats:	3
						).
				].
		].

	^ joints.
]

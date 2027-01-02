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
	|
		source
	|

	source := self document.

	(
		source
			nextSigned:	4
	)
		timesRepeat:
		[
			"the name and the English name"
			2
				timesRepeat:
				[
					source nextText.
				].

			source
				skip:	1.

			(
				source
					nextSigned:	4
			)
				timesRepeat:
				[
					|
						size
					|

					size := source morphIndexSize.

					0 =
					(
						source
							nextUnsigned:	1
					)
						ifTrue:
						[
							size := source boneIndexSize.
						].

					source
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
		columns
		bytesClass
		sceneNamespace
		source
	|

	source := self document.
	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.

	count :=
		source
			nextSigned:	4.

	columns :=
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

			columns names
				at:	row
				put:	source nextText.

			source nextText.

			columns bones
				signedLongAt:	offset + 1
				put:
				(
					source
						nextSigned:	source boneIndexSize
				).

			columns groups
				at:	row
				put:
				(
					source
						nextUnsigned:	1
				).

			columns masks
				unsignedShortAt:	index * 2 + 1
				put:
				(
					source
						nextUnsigned:	2
				).

			columns shapes
				at:	row
				put:
				(
					source
						nextUnsigned:	1
				).

			{
				columns sizes.
				columns positions
			}
				do:
				[ :each |
					bytesClass
						floats:	each
						at:	index
						put:
						(
							source
								nextFloats:	3
						).
				].

			bytesClass
				floats:	columns rotations
				at:	index
				put:	self nextQuaternion.

			{
				columns masses.
				columns linearDampings.
				columns angularDampings.
				columns restitutions.
				columns frictions
			}
				do:
				[ :each |
					each
						float32AtOffset:	offset
						put:	source nextFloat.
				].

			columns modes
				at:	row
				put:
				(
					source
						nextUnsigned:	1
				).
		].

	^ columns.
]

{ #category : 'reading' }
PhysicsReaderScenePmxRudesheim >> readJoints [
	|
		count
		columns
		bytesClass
		sceneNamespace
		source
	|

	source := self document.
	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.

	count :=
		source
			nextSigned:	4.

	columns :=
		sceneNamespace JointsPhysics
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
			offset := index * 4 + 1.

			columns names
				at:	row
				put:	source nextText.

			source nextText.

			columns types
				at:	row
				put:
				(
					source
						nextUnsigned:	1
				).

			{
				columns bodiesA.
				columns bodiesB
			}
				do:
				[ :each |
					each
						signedLongAt:	offset
						put:
						(
							source
								nextSigned:	source rigidBodyIndexSize
						).
				].

			bytesClass
				floats:	columns positions
				at:	index
				put:
				(
					source
						nextFloats:	3
				).

			bytesClass
				floats:	columns rotations
				at:	index
				put:	self nextQuaternion.

			{
				columns translationLower.
				columns translationUpper.
				columns rotationLower.
				columns rotationUpper.
				columns translationSprings.
				columns rotationSprings
			}
				do:
				[ :each |
					bytesClass
						floats:	each
						at:	index
						put:
						(
							source
								nextFloats:	3
						).
				].
		].

	^ columns.
]

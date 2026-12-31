"
The PMX reader of the viewer, keeping what it passes over: the spherical deform of vertices and the inverse kinematics of bones. solvers: per bone, no or one InverseKinematicsSceneVmdRudesheim.
"
Class {
	#name : 'PmxFileScenePmxRudesheim',
	#superclass : 'MikuSurfPmxReader',
	#instVars : [
		'sphericalIndices',
		'sphericalParameters',
		'solvers',
		'pendingSolvers'
	],
	#category : 'Rudesheim-ScenePmx-Reading',
	#package : 'Rudesheim-ScenePmx',
	#tag : 'Reading'
}

{ #category : 'defaults' }
PmxFileScenePmxRudesheim >> defaultSphericalIndices [
	^ OrderedCollection new.
]

{ #category : 'accessing' }
PmxFileScenePmxRudesheim >> sphericalIndices [
	^ sphericalIndices
		ifNil:
		[
			sphericalIndices := self defaultSphericalIndices.
		].
]

{ #category : 'accessing' }
PmxFileScenePmxRudesheim >> sphericalIndices: anOrderedCollection [
	sphericalIndices := anOrderedCollection.
]

{ #category : 'defaults' }
PmxFileScenePmxRudesheim >> defaultSphericalParameters [
	^ OrderedCollection new.
]

{ #category : 'accessing' }
PmxFileScenePmxRudesheim >> sphericalParameters [
	^ sphericalParameters
		ifNil:
		[
			sphericalParameters := self defaultSphericalParameters.
		].
]

{ #category : 'accessing' }
PmxFileScenePmxRudesheim >> sphericalParameters: anOrderedCollection [
	sphericalParameters := anOrderedCollection.
]

{ #category : 'defaults' }
PmxFileScenePmxRudesheim >> defaultSolvers [
	^ OrderedCollection new.
]

{ #category : 'accessing' }
PmxFileScenePmxRudesheim >> solvers [
	^ solvers
		ifNil:
		[
			solvers := self defaultSolvers.
		].
]

{ #category : 'accessing' }
PmxFileScenePmxRudesheim >> solvers: anOrderedCollection [
	solvers := anOrderedCollection.
]

{ #category : 'defaults' }
PmxFileScenePmxRudesheim >> defaultPendingSolvers [
	^ OrderedCollection new.
]

{ #category : 'accessing' }
PmxFileScenePmxRudesheim >> pendingSolvers [
	^ pendingSolvers
		ifNil:
		[
			pendingSolvers := self defaultPendingSolvers.
		].
]

{ #category : 'accessing' }
PmxFileScenePmxRudesheim >> pendingSolvers: anOrderedCollection [
	pendingSolvers := anOrderedCollection.
]

{ #category : 'reading' }
PmxFileScenePmxRudesheim >> readVertices [
	"as the superclass, keeping C, R0 and R1 of the spherically deformed vertices"
	|
		count
		data
		deforms
		skins
	|

	count :=
		self byteReader
			nextSigned:	4.

	data :=
		ByteArray
			new:	count * 36.

	deforms := MikuSurfDeform all.

	skins :=
		Array
			new:	count.

	0
		to:	count - 1
		do:
		[ :index |
			|
				values
				type
			|

			values :=
				self byteReader
					nextFloats:	8.

			values
				at:	3
				put:	values third negated.

			values
				at:	6
				put:
				(
					values
						at:	6
				) negated.

			self byteReader
				skip:	16 * self additionalCoordinateCount.

			type :=
				self byteReader
					nextUnsigned:	1.

			type = 3
				ifFalse:
				[
					skins
						at:	index + 1
						put:
						(
							(
								deforms
									at:	type + 1
							)
								readFrom:	self byteReader
								size:	self boneIndexSize
						).
				].

			type = 3
				ifTrue:
				[
					skins
						at:	index + 1
						put:
						(
							self
								readSphericalSkinOf:	index
						).
				].

			values ,
			{
				self byteReader nextFloat
			}
				withIndexDo:
				[ :value :column |
					data
						float32AtOffset:
							index * 36 +
							(
								( ( column - 1 ) ) * 4
							)
						put:	value.
				].
		].

	self model
		vertexData:	data.

	self model
		skins:	skins.
]

{ #category : 'reading' }
PmxFileScenePmxRudesheim >> readSphericalSkinOf: aVertexInteger [
	"the bones and weight are laid out as for two bones"
	|
		skin
	|

	skin :=
		MikuSurfPairDeform new
			readFrom:	self byteReader
			size:	self boneIndexSize.

	self sphericalIndices
		add:	aVertexInteger.

	self sphericalParameters
		addAll:
		(
			self byteReader
				nextFloats:	9
		).

	^ skin.
]

{ #category : 'reading' }
PmxFileScenePmxRudesheim >> skipInverseKinematics [
	|
		solver
	|

	solver :=
		Rudesheim Scene Vmd InverseKinematics new
			target:
			(
				self byteReader
					nextSigned:	self boneIndexSize
			);
			loopCount:
			(
				self byteReader
					nextSigned:	4
			);
			unitAngle:	self byteReader nextFloat;
			yourself.

	solver
		links:
		(
			(
				1
					to:
					(
						self byteReader
							nextSigned:	4
					)
			) asArray
				collect:
				[ :each |
					self readLink.
				]
		).

	self pendingSolvers
		add:	solver.
]

{ #category : 'reading' }
PmxFileScenePmxRudesheim >> readLink [
	|
		link
	|

	link :=
		Rudesheim Scene Vmd Link new
			bone:
			(
				self byteReader
					nextSigned:	self boneIndexSize
			);
			yourself.

	(
		self byteReader
			nextUnsigned:	1
	) = 1
		ifTrue:
		[
			link
				lower:
				(
					self byteReader
						nextFloats:	3
				);
				upper:
				(
					self byteReader
						nextFloats:	3
				).
		].

	^ link.
]

{ #category : 'reading' }
PmxFileScenePmxRudesheim >> readBone [
	|
		bone
	|

	self pendingSolvers removeAll.
	bone := super readBone.

	self solvers
		add:	self pendingSolvers asArray.

	^ bone.
]

"
One frame of an MMD rig: the keys go into translations and rotations, then append and inverse kinematics are solved in the order of the rig. Everything is in file coordinates.
"
Class {
	#name : 'PoseSceneVmdRudesheim',
	#superclass : 'Object',
	#instVars : [
		'bones',
		'translations',
		'rotations',
		'ikRotations',
		'appendRotations',
		'appendTranslations',
		'disabled',
		'order'
	],
	#category : 'Rudesheim-SceneVmd-Rig',
	#package : 'Rudesheim-SceneVmd',
	#tag : 'Rig'
}

{ #category : 'defaults' }
PoseSceneVmdRudesheim >> defaultBones [
	^ self
		error:	'bones is not set'.
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> bones [
	^ bones
		ifNil:
		[
			bones := self defaultBones.
		].
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> bones: anArray [
	bones := anArray.
]

{ #category : 'defaults' }
PoseSceneVmdRudesheim >> defaultTranslations [
	^
	(
		1
			to:	self bones size
	) asArray
		collect:
		[ :each |
			#( 0 0 0 ).
		].
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> translations [
	^ translations
		ifNil:
		[
			translations := self defaultTranslations.
		].
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> translations: anArray [
	translations := anArray.
]

{ #category : 'defaults' }
PoseSceneVmdRudesheim >> defaultRotations [
	|
		quaternionClass
	|

	quaternionClass := Rudesheim Scene Quaternion.

	^
	(
		1
			to:	self bones size
	) asArray
		collect:
		[ :each |
			quaternionClass new.
		].
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> rotations [
	^ rotations
		ifNil:
		[
			rotations := self defaultRotations.
		].
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> rotations: anArray [
	rotations := anArray.
]

{ #category : 'defaults' }
PoseSceneVmdRudesheim >> defaultIkRotations [
	|
		quaternionClass
	|

	quaternionClass := Rudesheim Scene Quaternion.

	^
	(
		1
			to:	self bones size
	) asArray
		collect:
		[ :each |
			quaternionClass new.
		].
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> ikRotations [
	^ ikRotations
		ifNil:
		[
			ikRotations := self defaultIkRotations.
		].
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> ikRotations: anArray [
	ikRotations := anArray.
]

{ #category : 'defaults' }
PoseSceneVmdRudesheim >> defaultAppendRotations [
	|
		quaternionClass
	|

	quaternionClass := Rudesheim Scene Quaternion.

	^
	(
		1
			to:	self bones size
	) asArray
		collect:
		[ :each |
			quaternionClass new.
		].
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> appendRotations [
	^ appendRotations
		ifNil:
		[
			appendRotations := self defaultAppendRotations.
		].
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> appendRotations: anArray [
	appendRotations := anArray.
]

{ #category : 'defaults' }
PoseSceneVmdRudesheim >> defaultAppendTranslations [
	^
	(
		1
			to:	self bones size
	) asArray
		collect:
		[ :each |
			#( 0 0 0 ).
		].
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> appendTranslations [
	^ appendTranslations
		ifNil:
		[
			appendTranslations := self defaultAppendTranslations.
		].
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> appendTranslations: anArray [
	appendTranslations := anArray.
]

{ #category : 'defaults' }
PoseSceneVmdRudesheim >> defaultDisabled [
	^ Set new.
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> disabled [
	^ disabled
		ifNil:
		[
			disabled := self defaultDisabled.
		].
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> disabled: aSet [
	disabled := aSet.
]

{ #category : 'instance creation' }
PoseSceneVmdRudesheim class >> on: anArray [
	"anArray: RigBoneSceneVmdRudesheim in file order. Bone numbers count from 0."
	^ self new
		bones:	anArray;
		yourself.
]

{ #category : 'private' }
PoseSceneVmdRudesheim >> key: aFirstInteger
precedes: aSecondInteger [
	|
		first
		second
	|

	first :=
		self bones
			at:	aFirstInteger.

	second :=
		self bones
			at:	aSecondInteger.

	first isAfterPhysics = second isAfterPhysics
		ifFalse:
		[
			^ second isAfterPhysics.
		].

	first level = second level
		ifFalse:
		[
			^ first level < second level.
		].

	^ aFirstInteger <= aSecondInteger.
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> offsetOf: anIndexInteger [
	"from the parent in the rest pose"
	|
		bone
	|

	bone :=
		self bones
			at:	anIndexInteger.

	bone parent < 0
		ifTrue:
		[
			^ bone rest translation.
		].

	^ bone rest translation -
	(
		self bones
			at:	bone parent + 1
	) rest translation.
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> turnOf: anIndexInteger [
	"the rotation before appending: the key, turned by inverse kinematics"
	^
	(
		self ikRotations
			at:	anIndexInteger
	) *
	(
		self rotations
			at:	anIndexInteger
	).
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> localRotationOf: anIndexInteger [
	^
	(
		self
			turnOf:	anIndexInteger
	) *
	(
		self appendRotations
			at:	anIndexInteger
	).
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> localPositionOf: anIndexInteger [
	^
	(
		self
			offsetOf:	anIndexInteger
	) +
	(
		self translations
			at:	anIndexInteger
	) +
	(
		self appendTranslations
			at:	anIndexInteger
	).
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> worldOf: anIndexInteger [
	"{ position. rotation }"
	|
		parent
		above
	|

	parent :=
	(
		self bones
			at:	anIndexInteger
	) parent.

	parent < 0
		ifTrue:
		[
			^
			{
				self
					localPositionOf:	anIndexInteger.
				self
					localRotationOf:	anIndexInteger
			}.
		].

	above :=
		self
			worldOf:	parent + 1.

	^
	{
		above first +
		(
			above second
				rotate:
				(
					self
						localPositionOf:	anIndexInteger
				)
		).
		above second *
		(
			self
				localRotationOf:	anIndexInteger
		)
	}.
]

{ #category : 'solving' }
PoseSceneVmdRudesheim >> appendTo: anIndexInteger [
	|
		bone
		source
		sourceBone
		turn
		move
	|

	bone :=
		self bones
			at:	anIndexInteger.

	bone appendSource < 0
		ifTrue:
		[
			^ self.
		].

	source := bone appendSource + 1.

	sourceBone :=
		self bones
			at:	source.

	bone isRotationAppended
		ifTrue:
		[
			turn :=
				self rotations
					at:	source.

			sourceBone isRotationAppended
				ifTrue:
				[
					turn :=
						self appendRotations
							at:	source.
				].

			turn :=
			(
				self ikRotations
					at:	source
			) * turn.

			self appendRotations
				at:	anIndexInteger
				put:
				(
					turn
						scaledBy:	bone appendRatio
				).
		].

	bone isTranslationAppended
		ifTrue:
		[
			move :=
				self translations
					at:	source.

			sourceBone isTranslationAppended
				ifTrue:
				[
					move :=
						self appendTranslations
							at:	source.
				].

			self appendTranslations
				at:	anIndexInteger
				put:	move * bone appendRatio.
		].
]

{ #category : 'solving' }
PoseSceneVmdRudesheim >> solve [
	self order
		do:
		[ :each |
			self
				appendTo:	each.

			(
				self disabled
					includes:	each - 1
			)
				ifFalse:
				[
					(
						self bones
							at:	each
					) inverseKinematics
						do:
						[ :solver |
							self
								reach:	each
								with:	solver.
						].
				].
		].
]

{ #category : 'solving' }
PoseSceneVmdRudesheim >> worlds [
	"solves and answers one AffineSceneRudesheim per bone"
	self solve.

	^
	(
		1
			to:	self bones size
	) asArray
		collect:
		[ :each |
			|
				world
			|

			world :=
				self
					worldOf:	each.

			world second
				asAffineWithTranslation:	world first.
		].
]

{ #category : 'private' }
PoseSceneVmdRudesheim >> distanceFrom: aTargetInteger
to: aGoalArray [
	^
	(
		(
			self
				worldOf:	aTargetInteger
		) first - aGoalArray
	) lengthRudesheim.
]

{ #category : 'solving' }
PoseSceneVmdRudesheim >> reach: anIndexInteger
with: aSolverInverseKinematicsSceneVmdRudesheim [
	"cyclic coordinate descent, keeping the best turns seen"
	|
		solver
		goal
		target
		planes
		best
		kept
		quaternionClass
	|

	quaternionClass := Rudesheim Scene Quaternion.
	solver := aSolverInverseKinematicsSceneVmdRudesheim.

	goal :=
	(
		self
			worldOf:	anIndexInteger
	) first.

	target := solver target + 1.

	solver links
		do:
		[ :each |
			self ikRotations
				at:	each bone + 1
				put:	quaternionClass new.
		].

	planes := Dictionary new.

	best :=
		self
			distanceFrom:	target
			to:	goal.

	best < 1.0e-5
		ifTrue:
		[
			^ self.
		].

	kept :=
		solver links
			collect:
			[ :each |
				self ikRotations
					at:	each bone + 1.
			].

	1
		to:	solver loopCount
		do:
		[ :iteration |
			|
				distance
			|

			solver links
				do:
				[ :each |
					each bone = solver target
						ifFalse:
						[
							self
								turn:	each
								towards:	goal
								from:	target
								solver:	solver
								iteration:	iteration
								planes:	planes.
						].
				].

			distance :=
				self
					distanceFrom:	target
					to:	goal.

			distance < best
				ifFalse:
				[
					solver links
						with:	kept
						do:
						[ :each :turn |
							self ikRotations
								at:	each bone + 1
								put:	turn.
						].

					^ self.
				].

			best := distance.

			kept :=
				solver links
					collect:
					[ :each |
						self ikRotations
							at:	each bone + 1.
					].

			best < 1.0e-5
				ifTrue:
				[
					^ self.
				].
		].
]

{ #category : 'solving' }
PoseSceneVmdRudesheim >> turn: aLinkSceneVmdRudesheim
towards: aGoalArray
from: aTargetInteger
solver: aSolverInverseKinematicsSceneVmdRudesheim
iteration: anIterationInteger
planes: aPlaneDictionary [
	"turns one link so that the target comes nearer to the goal"
	|
		link
		index
		world
		back
		wanted
		found
		axis
	|

	link := aLinkSceneVmdRudesheim.
	index := link bone + 1.

	world :=
		self
			worldOf:	index.

	back := world second conjugate.

	wanted :=
	(
		back
			rotate:	aGoalArray - world first
	) normalizedRudesheim.

	found :=
	(
		back
			rotate:
			(
				self
					worldOf:	aTargetInteger
			) first - world first
	) normalizedRudesheim.

	(
		self
			isSingleAxis:	link
	)
		ifTrue:
		[
			^ self
				turnInPlane:	link
				wanted:	wanted
				found:	found
				step:	aSolverInverseKinematicsSceneVmdRudesheim unitAngle
				iteration:	anIterationInteger
				planes:	aPlaneDictionary.
		].

	axis :=
		found
			crossRudesheim:	wanted.

	axis lengthRudesheim < 1.0e-9
		ifTrue:
		[
			^ self.
		].

	axis := axis normalizedRudesheim.

	self
		turn:	link
		by:	axis
		angle:
		(
			(
				self
					angleBetween:	found
					and:	wanted
			)
				min:	aSolverInverseKinematicsSceneVmdRudesheim unitAngle
		).
]

{ #category : 'testing' }
PoseSceneVmdRudesheim >> isSingleAxis: aLinkSceneVmdRudesheim [
	aLinkSceneVmdRudesheim isLimited
		ifFalse:
		[
			^ false.
		].

	^ 0 < aLinkSceneVmdRudesheim singleAxis.
]

{ #category : 'private' }
PoseSceneVmdRudesheim >> angleBetween: aFirstArray
and: aSecondArray [
	^
	(
		(
			( aFirstArray * aSecondArray ) sum
				max:	-1
		)
			min:	1
	) arcCos.
]

{ #category : 'solving' }
PoseSceneVmdRudesheim >> turn: aLinkSceneVmdRudesheim
by: anAxisArray
angle: anAngleNumber [
	|
		index
		key
		turned
	|

	index := aLinkSceneVmdRudesheim bone + 1.

	key :=
		self rotations
			at:	index.

	turned :=
	(
		self
			turnOf:	index
	) *
	(
		Rudesheim Scene Quaternion
			axis:	anAxisArray
			angle:	anAngleNumber
	).

	aLinkSceneVmdRudesheim isLimited
		ifTrue:
		[
			turned :=
				self
					limited:	turned
					by:	aLinkSceneVmdRudesheim.
		].

	self ikRotations
		at:	index
		put:	turned * key conjugate.
]

{ #category : 'private' }
PoseSceneVmdRudesheim >> axisRotation: anAxisInteger
angle: anAngleNumber [
	|
		axis
	|

	axis := #( 0 0 0 ) copy.

	axis
		at:	anAxisInteger
		put:	1.

	^ Rudesheim Scene Quaternion
		axis:	axis
		angle:	anAngleNumber.
]

{ #category : 'solving' }
PoseSceneVmdRudesheim >> limited: aQuaternionSceneRudesheim
by: aLinkSceneVmdRudesheim [
	"Euler angles of R = Rx Ry Rz, each held inside its range"
	|
		matrix
		angles
		held
	|

	matrix :=
		aQuaternionSceneRudesheim
			asAffineWithTranslation:	#( 0 0 0 ).

	angles :=
	{
		(
			matrix
				atRow:	2
				column:	3
		) negated
			arcTan:
			(
				matrix
					atRow:	3
					column:	3
			).
		(
			(
				(
					matrix
						atRow:	1
						column:	3
				)
					max:	-1
			)
				min:	1
		) arcSin.
		(
			matrix
				atRow:	1
				column:	2
		) negated
			arcTan:
			(
				matrix
					atRow:	1
					column:	1
			)
	}.

	held :=
		#( 1 2 3 )
			collect:
			[ :each |
				self
					axisRotation:	each
					angle:
					(
						(
							(
								angles
									at:	each
							)
								max:
								(
									aLinkSceneVmdRudesheim lower
										at:	each
								)
						)
							min:
							(
								aLinkSceneVmdRudesheim upper
									at:	each
							)
					).
			].

	^ ( held first * held second ) * held third.
]

{ #category : 'solving' }
PoseSceneVmdRudesheim >> turnInPlane: aLinkSceneVmdRudesheim
wanted: aWantedArray
found: aFoundArray
step: aStepNumber
iteration: anIterationInteger
planes: aPlaneDictionary [
	"a hinge such as a knee: only the angle about its axis is kept, and a straight joint is bent to the allowed side"
	|
		link
		index
		axis
		angle
		forward
		backward
		previous
		next
		lower
		upper
		middle
	|

	link := aLinkSceneVmdRudesheim.
	index := link bone + 1.
	axis := link singleAxis.

	angle :=
	(
		self
			angleBetween:	aFoundArray
			and:	aWantedArray
	)
		min:	aStepNumber.

	forward :=
		self
			angleBetween:
			(
				(
					self
						axisRotation:	axis
						angle:	angle
				)
					rotate:	aFoundArray
			)
			and:	aWantedArray.

	backward :=
		self
			angleBetween:
			(
				(
					self
						axisRotation:	axis
						angle:	angle negated
				)
					rotate:	aFoundArray
			)
			and:	aWantedArray.

	backward < forward
		ifTrue:
		[
			angle := angle negated.
		].

	previous :=
		aPlaneDictionary
			at:	index
			ifAbsent:
			[
				0.
			].

	next := previous + angle.

	lower :=
		link lower
			at:	axis.

	upper :=
		link upper
			at:	axis.

	anIterationInteger = 1
		ifTrue:
		[
			next :=
				self
					side:	next
					lower:	lower
					upper:	upper.
		].

	next :=
	(
		next
			max:	lower
	)
		min:	upper.

	aPlaneDictionary
		at:	index
		put:	next.

	middle :=
		self
			axisRotation:	axis
			angle:	next.

	self ikRotations
		at:	index
		put:
			middle *
			(
				self rotations
					at:	index
			) conjugate.
]

{ #category : 'private' }
PoseSceneVmdRudesheim >> side: anAngleNumber
lower: aLowerNumber
upper: anUpperNumber [
	"the angle or its opposite, whichever suits the range"
	|
		middle
	|

	(
		anAngleNumber
			between:	aLowerNumber
			and:	anUpperNumber
	)
		ifTrue:
		[
			^ anAngleNumber.
		].

	(
		anAngleNumber negated
			between:	aLowerNumber
			and:	anUpperNumber
	)
		ifTrue:
		[
			^ anAngleNumber negated.
		].

	middle :=
	( ( aLowerNumber + anUpperNumber ) ) / 2.

	( middle - anAngleNumber ) abs > ( middle + anAngleNumber ) abs
		ifTrue:
		[
			^ anAngleNumber negated.
		].

	^ anAngleNumber.
]

{ #category : 'defaults' }
PoseSceneVmdRudesheim >> defaultOrder [
	^ self collectOrder.
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> order [
	^ order
		ifNil:
		[
			order := self defaultOrder.
		].
]

{ #category : 'accessing' }
PoseSceneVmdRudesheim >> order: anArray [
	order := anArray.
]

{ #category : 'private' }
PoseSceneVmdRudesheim >> collectOrder [
	^
	(
		(
			1
				to:	self bones size
		) asArray
			asSortedCollection:
			[ :first :second |
				self
					key:	first
					precedes:	second.
			]
	) asArray.
]

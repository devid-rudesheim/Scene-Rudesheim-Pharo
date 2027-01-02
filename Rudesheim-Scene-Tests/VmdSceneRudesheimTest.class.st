"
VMD motions, inverse kinematics and appending, on rigs made here.
"
Class {
	#name : 'VmdSceneRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Scene-Tests-Tests',
	#package : 'Rudesheim-Scene-Tests',
	#tag : 'Tests'
}

{ #category : 'fixtures' }
VmdSceneRudesheimTest >> boneNamed: aString
parent: aParentInteger
at: anArray [
	|
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	^ sceneNamespace Vmd RigBone new
		name:	aString;
		parent:	aParentInteger;
		rest:
		(
			sceneNamespace Affine
				rows:
				{
					1.
					0.
					0.
					anArray first.
					0.
					1.
					0.
					anArray second.
					0.
					0.
					1.
					anArray third
				}
		);
		yourself.
]

{ #category : 'fixtures' }
VmdSceneRudesheimTest >> legBones [
	"hip, knee, ankle straight down, and the goal of the ankle. The knee is a hinge that bends one way."
	|
		goal
		linkVmdClass
		vmdClass
	|

	vmdClass := Rudesheim Scene Vmd.
	linkVmdClass := vmdClass Link.

	goal :=
		self
			boneNamed:	'足ＩＫ'
			parent:	-1
			at:	#( 0 0 0 ).

	goal
		level:	1;
		inverseKinematics:
		{
			vmdClass InverseKinematics new
				target:	2;
				loopCount:	40;
				unitAngle:	1;
				links:
				{
					linkVmdClass new
						bone:	1;
						lower:
						{
							Float pi negated.
							0.
							0
						};
						upper:
						{
							-0.008.
							0.
							0
						};
						yourself.
					linkVmdClass new
						bone:	0;
						yourself
				};
				yourself
		}.

	^
	{
		self
			boneNamed:	'足'
			parent:	-1
			at:	#( 0 10 0 ).
		self
			boneNamed:	'ひざ'
			parent:	0
			at:	#( 0 5 0 ).
		self
			boneNamed:	'足首'
			parent:	1
			at:	#( 0 0 0 ).
		goal
	}.
]

{ #category : 'asserting' }
VmdSceneRudesheimTest >> assert: anArray
near: anExpectedArray
within: aToleranceNumber [
	anArray
		with:	anExpectedArray
		do:
		[ :mine :theirs |
			self
				assert:	( mine - theirs ) abs < aToleranceNumber.
		].
]

{ #category : 'tests' }
VmdSceneRudesheimTest >> testShiftJisEncodesNames [
	|
		shiftJisVmdClass
	|

	shiftJisVmdClass := Rudesheim Scene Vmd ShiftJis.

	{
		{
			'センター'.
			#[131 90 131 147 131 94 129 91]
		}.
		{
			'ab'.
			#[97 98]
		}
	}
		do:
		[ :each |
			self
				assert:
				(
					shiftJisVmdClass
						encode:	each first
				)
				equals:	each last.
		].
]

{ #category : 'tests' }
VmdSceneRudesheimTest >> testInverseKinematicsBendsTheKneeToTheGoal [
	|
		pose
		worlds
	|

	pose :=
		Rudesheim Scene Vmd Pose
			on:	self legBones.

	pose translations
		at:	4
		put:	#( 0 3 0 ).

	worlds := pose worlds.

	self
		assert:
		(
			worlds
				at:	3
		) translation
		near:	#( 0 3 0 )
		within:	0.05.

	"the knee has left the straight line, to the side that the limit allows"
	self
		assert:
		(
			worlds
				at:	2
		) translation third abs > 1.

	self
		assert:
		(
			pose ikRotations
				at:	2
		) x < 0.
]

{ #category : 'tests' }
VmdSceneRudesheimTest >> testDisabledInverseKinematicsLeavesTheLeg [
	|
		pose
	|

	pose :=
		Rudesheim Scene Vmd Pose
			on:	self legBones.

	pose translations
		at:	4
		put:	#( 0 3 0 ).

	pose disabled
		add:	3.

	self
		assert:
		(
			pose worlds
				at:	3
		) translation
		near:	#( 0 0 0 )
		within:	1.0e-6.
]

{ #category : 'tests' }
VmdSceneRudesheimTest >> testAppendTurnsByARatioOfTheSource [
	|
		bones
		pose
		half
		quaternionClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	quaternionClass := sceneNamespace Quaternion.

	bones :=
	{
		self
			boneNamed:	'source'
			parent:	-1
			at:	#( 0 0 0 ).
		(
			self
				boneNamed:	'follower'
				parent:	-1
				at:	#( 1 0 0 )
		)
			appendSource:	0;
			appendRatio:	0.5;
			isRotationAppended:	true;
			isTranslationAppended:	true;
			yourself
	}.

	pose :=
		sceneNamespace Vmd Pose
			on:	bones.

	pose rotations
		at:	1
		put:
		(
			quaternionClass
				axis:	#( 0 0 1 )
				angle:	1
		).

	pose translations
		at:	1
		put:	#( 0 2 0 ).

	pose solve.

	half :=
		quaternionClass
			axis:	#( 0 0 1 )
			angle:	0.5.

	self
		assert:
		(
			pose
				worldOf:	2
		) second asArray
		near:	half asArray
		within:	1.0e-9.

	self
		assert:
		(
			pose
				worldOf:	2
		) first
		near:	#( 1 1 0 )
		within:	1.0e-9.
]

{ #category : 'fixtures' }
VmdSceneRudesheimTest >> name: aString
length: aLengthInteger [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	aLengthInteger.

	(
		Rudesheim Scene Vmd ShiftJis
			encode:	aString
	)
		doWithIndex:
		[ :each :index |
			bytes
				at:	index
				put:	each.
		].

	^ bytes.
]

{ #category : 'fixtures' }
VmdSceneRudesheimTest >> integer: anInteger [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	4.

	bytes
		unsignedLongAt:	1
		put:	anInteger.

	^ bytes.
]

{ #category : 'fixtures' }
VmdSceneRudesheimTest >> curveBytes [
	"linear on every channel"
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	64.

	#( 1 17 33 49 )
		do:
		[ :each |
			#( 20 20 107 107 )
				doWithIndex:
				[ :value :index |
					bytes
						at:
							each +
							(
								( ( index - 1 ) ) * 4
							)
						put:	value.
				].
		].

	^ bytes.
]

{ #category : 'fixtures' }
VmdSceneRudesheimTest >> vmdBytes [
	"the bone センター moves from 0 to 0 4 0 and turns a quarter about y over 30 frames; the morph あ goes from 0 to 1"
	|
		bytesClass
		quaternionClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	bytesClass := sceneNamespace Bytes.
	quaternionClass := sceneNamespace Quaternion.

	^ ByteArray
		streamContents:
		[ :stream |
			|
				header
			|

			header :=
				ByteArray
					new:	30.

			header
				replaceFrom:	1
				to:	25
				with:	'Vocaloid Motion Data 0002' asByteArray
				startingAt:	1.

			stream
				nextPutAll:	header;
				nextPutAll:
				(
					ByteArray
						new:	20
				);
				nextPutAll:
				(
					self
						integer:	2
				).

			{
				{
					30.
					#( 0 4 0 ).
					quaternionClass
						axis:	#( 0 1 0 )
						angle:	Float pi / 2
				}.
				{
					0.
					#( 0 0 0 ).
					quaternionClass new
				}
			}
				do:
				[ :key |
					stream
						nextPutAll:
						(
							self
								name:	'センター'
								length:	15
						);
						nextPutAll:
						(
							self
								integer:	key first
						);
						nextPutAll:
						(
							bytesClass
								bytesOfFloats:	key second
						);
						nextPutAll:
						(
							bytesClass
								bytesOfFloats:	key third asArray
						);
						nextPutAll:	self curveBytes.
				].

			stream
				nextPutAll:
				(
					self
						integer:	2
				).

			#( #(0 0) #(30 1) )
				do:
				[ :key |
					stream
						nextPutAll:
						(
							self
								name:	'あ'
								length:	15
						);
						nextPutAll:
						(
							self
								integer:	key first
						);
						nextPutAll:
						(
							bytesClass
								bytesOfFloats:
								{
									key second
								}
						).
				].
		].
]

{ #category : 'tests' }
VmdSceneRudesheimTest >> testVmdMotionIsBakedOntoTheRig [
	|
		rig
		source
		motion
		track
		skeleton
		sceneNamespace
		vmdClass
	|

	sceneNamespace := Rudesheim Scene.
	vmdClass := sceneNamespace Vmd.

	rig :=
		vmdClass Rig new
			bones:
			{
				self
					boneNamed:	'センター'
					parent:	-1
					at:	#( 0 8 0 )
			};
			morphNames:	#( 'あ' );
			convention:
			(
				sceneNamespace Convention new
					unit:	0.5;
					basis:
					(
						sceneNamespace Affine
							scaleX:	1
							y:	1
							z:	-1
					);
					yourself
			);
			yourself.

	source :=
		vmdClass SourceMotion
			on:
			(
				vmdClass Document
					on:	self vmdBytes
			)
			rig:	rig.

	source checkMovesTheRig.

	self
		assert:	source endTime
		equals:	1.

	motion :=
		sceneNamespace MotionConverter
			convert:	source.

	self
		assert:	motion frameCount
		equals:	31.

	track := motion boneTracks first.

	self
		assert:
		(
			track
				translationAt:	15
		)
		near:	#( 0 1 0 )
		within:	1.0e-4.

	"a turn about y changes its sign when depth is mirrored"
	self
		assert:
		(
			track
				rotationAt:	30
		) asArray
		near:
		(
			sceneNamespace Quaternion
				axis:	#( 0 1 0 )
				angle:	Float pi / -2
		) asArray
		within:	1.0e-4.

	self
		assert:
		(
			(
				(
					motion
						morphWeightsAt:	0.5
				)
					at:	'あ'
			) - 0.5
		) abs < 1.0e-4.
]

{ #category : 'tests' }
VmdSceneRudesheimTest >> testVmdThatNamesNothingOfTheModelIsRejected [
	|
		rig
		vmdClass
	|

	vmdClass := Rudesheim Scene Vmd.

	rig :=
		vmdClass Rig new
			bones:
			{
				self
					boneNamed:	'other'
					parent:	-1
					at:	#( 0 0 0 )
			};
			yourself.

	self
		should:
		[
			(
				vmdClass SourceMotion
					on:
					(
						vmdClass Document
							on:	self vmdBytes
					)
					rig:	rig
			) checkMovesTheRig.
		]
		raise:	Error.
]

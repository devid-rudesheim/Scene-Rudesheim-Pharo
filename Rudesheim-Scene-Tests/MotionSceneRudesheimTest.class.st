Class {
	#name : 'MotionSceneRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Scene-Tests-Convert',
	#package : 'Rudesheim-Scene-Tests',
	#tag : 'Convert'
}

{ #category : 'fixtures' }
MotionSceneRudesheimTest >> boneNamed: aString
parent: aParentInteger
x: anXNumber [
	|
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	^ sceneNamespace SourceBone new
		name:	aString;
		parent:	aParentInteger;
		rest:
		(
			sceneNamespace Quaternion new
				asAffineWithTranslation:
				{
					anXNumber.
					0.
					0
				}
		);
		yourself.
]

{ #category : 'fixtures' }
MotionSceneRudesheimTest >> bones [
	"the child is listed before its parent"
	^
	{
		self
			boneNamed:	'child'
			parent:	1
			x:	2.
		self
			boneNamed:	'root'
			parent:	-1
			x:	1.
		self
			boneNamed:	'still'
			parent:	1
			x:	5
	}.
]

{ #category : 'fixtures' }
MotionSceneRudesheimTest >> sourceMotion [
	"the root turns a quarter around Z within one second; the child keeps its place on it"
	|
		bones
		quaternionClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	quaternionClass := sceneNamespace Quaternion.
	bones := self bones.

	^ sceneNamespace StubSourceMotion new
		name:	'turn';
		frameRate:	2;
		bones:	bones;
		transforming:
		[ :seconds |
			|
				angle
				turn
				root
			|

			angle := seconds * Float pi / 4.

			turn :=
				quaternionClass
					x:	0
					y:	0
					z:	angle sin
					w:	angle cos.

			root :=
				turn
					asAffineWithTranslation:	#( 1 0 0 ).

			{
				root
					composedWith:
					(
						quaternionClass new
							asAffineWithTranslation:	#( 1 0 0 )
					).
				root.
				root
					composedWith:
					(
						quaternionClass new
							asAffineWithTranslation:	#( 4 0 0 )
					)
			}.
		];
		weighting:
		[ :seconds |
			Dictionary new
				at:	'open'
				put:	seconds;
				at:	'shut'
				put:	0;
				yourself.
		];
		yourself.
]

{ #category : 'fixtures' }
MotionSceneRudesheimTest >> skeleton [
	|
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	^ sceneNamespace Skeleton new
		names:	#( 'child' 'root' 'still' );
		parents:
		(
			(
				ByteArray
					new:	12
			)
				signedLongAt:	1
				put:	1;
				signedLongAt:	5
				put:	-1;
				signedLongAt:	9
				put:	1;
				yourself
		);
		heads:
		(
			sceneNamespace Bytes
				bytesOfFloats:	#( 2 0 0 1 0 0 5 0 0 )
		);
		jointSlots:
		(
			(
				ByteArray
					new:	12
			)
				signedLongAt:	1
				put:	0;
				signedLongAt:	5
				put:	1;
				signedLongAt:	9
				put:	2;
				yourself
		);
		inverseBindMatrices:
		(
			ByteArray
				new:	144
		);
		yourself.
]

{ #category : 'asserting' }
MotionSceneRudesheimTest >> assertSlot: aSlotInteger
of: aByteArray
moves: aPointArray
to: anExpectedArray [
	|
		moved
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	moved :=
	(
		sceneNamespace Affine
			rows:
			(
				sceneNamespace Bytes
					floats:	aByteArray
					at:	aSlotInteger
					size:	12
			)
	)
		transformPoint:	aPointArray.

	moved
		with:	anExpectedArray
		do:
		[ :found :wanted |
			self
				assert:	( found - wanted ) abs < 1.0e-5.
		].
]

{ #category : 'tests' }
MotionSceneRudesheimTest >> testOnlyMovingBonesAndMorphsGetTracks [
	|
		motion
	|

	motion :=
		Rudesheim Scene MotionConverter
			convert:	self sourceMotion.

	self
		assert:	motion frameCount
		equals:	3.

	self
		assert:
		(
			motion boneTracks
				collect:
				[ :each |
					each boneName.
				]
		) asArray
		equals:	#( 'root' ).

	self
		assert:	motion boneTracks first translations size
		equals:	12.

	self
		assert:
		(
			motion morphTracks
				collect:
				[ :each |
					each morphName.
				]
		) asArray
		equals:	#( 'open' ).
]

{ #category : 'tests' }
MotionSceneRudesheimTest >> testPaletteCarriesTheChildrenWithTheRoot [
	|
		palette
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	palette :=
	(
		sceneNamespace Pose
			skeleton:	self skeleton
			motion:
			(
				sceneNamespace MotionConverter
					convert:	self sourceMotion
			)
	)
		paletteAt:	1.

	self
		assertSlot:	0
		of:	palette
		moves:	#( 2 0 0 )
		to:	#( 1 1 0 ).

	self
		assertSlot:	2
		of:	palette
		moves:	#( 5 0 0 )
		to:	#( 1 4 0 ).
]

{ #category : 'tests' }
MotionSceneRudesheimTest >> testPaletteBetweenFramesAndLooping [
	|
		motion
		pose
		half
		expected
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	motion :=
		sceneNamespace MotionConverter
			convert:	self sourceMotion.

	pose :=
		sceneNamespace Pose
			skeleton:	self skeleton
			motion:	motion.

	half := 2 sqrt / 2.

	expected :=
	{
		( 1 + half ).
		half.
		0
	}.

	self
		assertSlot:	0
		of:
		(
			pose
				paletteAt:	0.5
		)
		moves:	#( 2 0 0 )
		to:	expected.

	self
		assertSlot:	0
		of:
		(
			pose
				paletteAt:	3
		)
		moves:	#( 2 0 0 )
		to:	#( 1 1 0 ).

	motion
		isLooping:	true.

	self
		assertSlot:	0
		of:
		(
			pose
				paletteAt:	1.5
		)
		moves:	#( 2 0 0 )
		to:	expected.

	self
		assert:
		(
			(
				motion
					morphWeightsAt:	0.25
			)
				at:	'open'
		)
		equals:	0.25.
]

{ #category : 'tests' }
MotionSceneRudesheimTest >> testMirroredBasisAndUnitChangeTheMotionWithTheModel [
	|
		source
		motion
		palette
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	source := self sourceMotion.

	source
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
		).

	motion :=
		sceneNamespace MotionConverter
			convert:	source.

	palette :=
	(
		sceneNamespace Pose
			skeleton:
			(
				self skeleton
					heads:
					(
						sceneNamespace Bytes
							bytesOfFloats:	#( 1 0 0 0.5 0 0 2.5 0 0 )
					);
					yourself
			)
			motion:	motion
	)
		paletteAt:	1.

	self
		assertSlot:	0
		of:	palette
		moves:	#( 1 0 0 )
		to:	#( 0.5 0.5 0 ).
]

{ #category : 'tests' }
MotionSceneRudesheimTest >> testStoredMotionIsReadBack [
	|
		catalog
		directory
		sceneNamespace
		storeClass
	|

	sceneNamespace := Rudesheim Scene.
	storeClass := sceneNamespace Store.
	catalog := sceneNamespace Catalog new.

	catalog
		addMotion:
		(
			sceneNamespace MotionConverter
				convert:	self sourceMotion
		).

	directory := FileLocator temp asFileReference / ( 'scene-motion-test-' , UUID new asString36 ).
	[
		(
			storeClass
				onPath:	directory
		)
			write:	catalog.

		(
			storeClass
				onPath:	directory
		)
			readDo:
			[ :stored |
				self
					assertSlot:	0
					of:
					(
						(
							sceneNamespace Pose
								skeleton:	self skeleton
								motion:
								(
									stored
										motionNamed:	'turn'
								)
						)
							paletteAt:	1
					)
					moves:	#( 2 0 0 )
					to:	#( 1 1 0 ).
			].
	]
		ensure:
		[
			directory ensureDeleteAll.
		].
]

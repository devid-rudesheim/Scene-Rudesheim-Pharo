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
	^ SourceBoneSceneRudesheim new
		name:	aString;
		parent:	aParentInteger;
		rest:
		(
			QuaternionSceneRudesheim new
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
	|

	bones := self bones.

	^ SourceMotionSceneTestRudesheim new
		name:	'turn';
		frameRate:	2;
		bones:	bones;
		transforming:
		[ :seconds |
			|
				turn
				root
			|

			turn :=
				QuaternionSceneRudesheim
					x:	0
					y:	0
					z:	( seconds * Float pi / 4 ) sin
					w:	( seconds * Float pi / 4 ) cos.

			root :=
				turn
					asAffineWithTranslation:	#( 1 0 0 ).

			{
				root
					composedWith:
					(
						QuaternionSceneRudesheim new
							asAffineWithTranslation:	#( 1 0 0 )
					).
				root.
				root
					composedWith:
					(
						QuaternionSceneRudesheim new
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
	^ SkeletonSceneRudesheim new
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
			BytesSceneRudesheim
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
	|

	moved :=
	(
		AffineSceneRudesheim
			rows:
			(
				BytesSceneRudesheim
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
		MotionConverterSceneRudesheim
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
	|

	palette :=
	(
		PoseSceneRudesheim
			skeleton:	self skeleton
			motion:
			(
				MotionConverterSceneRudesheim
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
	|

	motion :=
		MotionConverterSceneRudesheim
			convert:	self sourceMotion.

	pose :=
		PoseSceneRudesheim
			skeleton:	self skeleton
			motion:	motion.

	half := 2 sqrt / 2.

	self
		assertSlot:	0
		of:
		(
			pose
				paletteAt:	0.5
		)
		moves:	#( 2 0 0 )
		to:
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
		to:
		{
			( 1 + half ).
			half.
			0
		}.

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
	|

	source := self sourceMotion.

	source
		convention:
		(
			ConventionSceneRudesheim new
				unit:	0.5;
				basis:
				(
					AffineSceneRudesheim
						scaleX:	1
						y:	1
						z:	-1
				);
				yourself
		).

	motion :=
		MotionConverterSceneRudesheim
			convert:	source.

	palette :=
	(
		PoseSceneRudesheim
			skeleton:
			(
				self skeleton
					heads:
					(
						BytesSceneRudesheim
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
	|

	catalog := CatalogSceneRudesheim new.

	catalog
		addMotion:
		(
			MotionConverterSceneRudesheim
				convert:	self sourceMotion
		).

	directory := FileLocator temp asFileReference / ( 'scene-motion-test-' , UUID new asString36 ).
	[
		(
			StoreSceneRudesheim
				onPath:	directory
		)
			write:	catalog.

		(
			StoreSceneRudesheim
				onPath:	directory
		)
			readDo:
			[ :stored |
				self
					assertSlot:	0
					of:
					(
						(
							PoseSceneRudesheim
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

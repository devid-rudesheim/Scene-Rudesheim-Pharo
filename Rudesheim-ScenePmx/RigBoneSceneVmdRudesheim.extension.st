Extension { #name : 'RigBoneSceneVmdRudesheim' }

{ #category : '*Rudesheim-ScenePmx' }
RigBoneSceneVmdRudesheim class >> fromPmxBone: aMikuSurfBone
solvers: aSolverArray [
	^ self new
		initializeFromPmxBone:	aMikuSurfBone
		solvers:	aSolverArray;
		yourself.
]

{ #category : '*Rudesheim-ScenePmx' }
RigBoneSceneVmdRudesheim >> initializeFromPmxBone: aMikuSurfBone
solvers: aSolverArray [
	"the head was mirrored by the reader of the viewer"
	|
		head
		flags
	|

	head := aMikuSurfBone head.
	flags := aMikuSurfBone flags.

	self
		name:	aMikuSurfBone name;
		parent:	aMikuSurfBone parent;
		rest:
		(
			Rudesheim Scene Affine
				rows:
				{
					1.
					0.
					0.
					head first.
					0.
					1.
					0.
					head second.
					0.
					0.
					1.
					head third negated
				}
		);
		level:	aMikuSurfBone layer;
		isAfterPhysics:
		(
			flags
				anyMask:	16r1000
		);
		inverseKinematics:	aSolverArray.

	aMikuSurfBone inheritances
		do:
		[ :each |
			self
				appendSource:	each first;
				appendRatio:	each second;
				isRotationAppended:
				(
					flags
						anyMask:	16r100
				);
				isTranslationAppended:
				(
					flags
						anyMask:	16r200
				).
		].
]

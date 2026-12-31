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
	|
		flags
	|

	flags := aMikuSurfBone flags.

	self
		name:	aMikuSurfBone name;
		parent:	aMikuSurfBone parent;
		rest:
		(
			Rudesheim Scene Affine
				fromPmxHead:	aMikuSurfBone head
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

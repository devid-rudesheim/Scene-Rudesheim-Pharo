Extension { #name : 'RigBoneSceneVmdRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
RigBoneSceneVmdRudesheim class >> fromPmxBone: aMikuSurfBone
solvers: aSolverArray [
	^ self new
		setFromPmxBone:	aMikuSurfBone
		solvers:	aSolverArray;
		yourself.
]

{ #category : '*Rudesheim-Scene-Pmx' }
RigBoneSceneVmdRudesheim >> setFromPmxBone: aMikuSurfBone
solvers: aSolverArray [
	|
		flags
	|

	flags := aMikuSurfBone flags.
	name := aMikuSurfBone name.
	parent := aMikuSurfBone parent.

	rest :=
		Rudesheim Scene Affine
			fromPmxHead:	aMikuSurfBone head.

	level := aMikuSurfBone layer.

	isAfterPhysics :=
		flags
			anyMask:	16r1000.

	inverseKinematics := aSolverArray.

	aMikuSurfBone inheritances
		do:
		[ :each |
			appendSource := each first.
			appendRatio := each second.

			isRotationAppended :=
				flags
					anyMask:	16r100.

			isTranslationAppended :=
				flags
					anyMask:	16r200.
		].
]

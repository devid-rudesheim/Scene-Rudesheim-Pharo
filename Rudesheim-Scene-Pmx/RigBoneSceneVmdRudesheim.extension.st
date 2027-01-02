Extension { #name : 'RigBoneSceneVmdRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
RigBoneSceneVmdRudesheim class >> fromPmxBone: aBoneScenePmxRudesheim [
	aBoneScenePmxRudesheim isLocalAppended
		ifTrue:
		[
			self
				error:	'local append is not supported: ' , aBoneScenePmxRudesheim name.
		].

	^ self new
		setFromPmxBone:	aBoneScenePmxRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Pmx' }
RigBoneSceneVmdRudesheim >> setFromPmxBone: aBoneScenePmxRudesheim [
	name := aBoneScenePmxRudesheim name.
	parent := aBoneScenePmxRudesheim parent.

	rest :=
		Rudesheim Scene Affine
			fromPmxHead:	aBoneScenePmxRudesheim head.

	level := aBoneScenePmxRudesheim level.
	isAfterPhysics := aBoneScenePmxRudesheim isAfterPhysics.
	inverseKinematics := aBoneScenePmxRudesheim solvers.

	aBoneScenePmxRudesheim inheritances
		do:
		[ :each |
			appendSource := each first.
			appendRatio := each second.
			isRotationAppended := aBoneScenePmxRudesheim isRotationAppended.
			isTranslationAppended := aBoneScenePmxRudesheim isTranslationAppended.
		].
]

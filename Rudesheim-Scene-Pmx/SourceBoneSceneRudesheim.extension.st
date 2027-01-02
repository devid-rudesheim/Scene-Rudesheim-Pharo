Extension { #name : 'SourceBoneSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
SourceBoneSceneRudesheim class >> fromPmxBone: aBoneScenePmxRudesheim [
	^ self
		name:	aBoneScenePmxRudesheim name
		parent:	aBoneScenePmxRudesheim parent
		rest:
		(
			Rudesheim Scene Affine
				fromPmxHead:	aBoneScenePmxRudesheim head
		).
]

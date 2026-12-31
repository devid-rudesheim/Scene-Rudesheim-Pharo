Extension { #name : 'MorphSceneRudesheim' }

{ #category : '*Rudesheim-ScenePmx' }
MorphSceneRudesheim class >> fromPmxMorph: aMikuSurfMorph [
	^ self new
		initializeFromPmxMorph:	aMikuSurfMorph;
		yourself.
]

{ #category : '*Rudesheim-ScenePmx' }
MorphSceneRudesheim >> initializeFromPmxMorph: aMikuSurfMorph [
	|
		offsets
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.
	offsets := aMikuSurfMorph offsets asArray.

	self
		name:	aMikuSurfMorph name;
		vertexIndices:
		(
			bytesClass
				bytesOfIntegers:
				(
					offsets
						collect:
						[ :each |
							each first.
						]
				)
		);
		deltas:
		(
			bytesClass
				bytesOfFloats:
				(
					offsets
						flatCollect:
						[ :each |
							{
								each second.
								each third.
								each fourth negated
							}.
						]
				)
		).
]

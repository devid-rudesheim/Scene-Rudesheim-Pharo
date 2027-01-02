Extension { #name : 'MorphSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
MorphSceneRudesheim class >> fromPmxMorph: aMorphScenePmxRudesheim [
	|
		offsets
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.
	offsets := aMorphScenePmxRudesheim offsets asArray.

	^ self
		name:	aMorphScenePmxRudesheim name
		vertexIndices:
		(
			bytesClass
				bytesOfIntegers:
				(
					offsets
						collect:	#first
				)
		)
		deltas:
		(
			bytesClass
				bytesOfFloats:
				(
					offsets
						flatCollect:	#allButFirst
				)
		).
]

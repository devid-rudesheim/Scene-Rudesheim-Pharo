Extension { #name : 'SphericalDeformSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
SphericalDeformSceneRudesheim class >> fromPmxVertices: aVerticesScenePmxRudesheim [
	|
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.

	^ self
		vertexIndices:
		(
			bytesClass
				bytesOfIntegers:	aVerticesScenePmxRudesheim sphericalIndices
		)
		parameters:
		(
			bytesClass
				bytesOfFloats:	aVerticesScenePmxRudesheim sphericalParameters
		).
]

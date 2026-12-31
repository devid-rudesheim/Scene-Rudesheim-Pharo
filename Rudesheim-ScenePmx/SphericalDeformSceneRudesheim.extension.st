Extension { #name : 'SphericalDeformSceneRudesheim' }

{ #category : '*Rudesheim-ScenePmx' }
SphericalDeformSceneRudesheim class >> fromPmxFile: aReaderPmxFileScenePmxRudesheim [
	|
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.

	^ self
		vertexIndices:
		(
			bytesClass
				bytesOfIntegers:	aReaderPmxFileScenePmxRudesheim sphericalIndices
		)
		parameters:
		(
			bytesClass
				bytesOfFloats:	aReaderPmxFileScenePmxRudesheim sphericalParameters
		).
]

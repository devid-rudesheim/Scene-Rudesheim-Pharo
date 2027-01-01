Extension { #name : 'SphericalDeformSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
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

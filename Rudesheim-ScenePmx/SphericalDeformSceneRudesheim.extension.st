Extension { #name : 'SphericalDeformSceneRudesheim' }

{ #category : '*Rudesheim-ScenePmx' }
SphericalDeformSceneRudesheim class >> fromPmxFile: aReaderPmxFileScenePmxRudesheim [
	^ self new
		initializeFromPmxFile:	aReaderPmxFileScenePmxRudesheim;
		yourself.
]

{ #category : '*Rudesheim-ScenePmx' }
SphericalDeformSceneRudesheim >> initializeFromPmxFile: aReaderPmxFileScenePmxRudesheim [
	|
		bytesClass
	|

	bytesClass := Rudesheim Scene Bytes.

	self
		vertexIndices:
		(
			bytesClass
				bytesOfIntegers:	aReaderPmxFileScenePmxRudesheim sphericalIndices
		);
		parameters:
		(
			bytesClass
				bytesOfFloats:	aReaderPmxFileScenePmxRudesheim sphericalParameters
		).
]

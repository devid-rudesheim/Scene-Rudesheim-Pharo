Extension { #name : 'SourceModelSceneRudesheim' }

{ #category : '*Rudesheim-ScenePmx' }
SourceModelSceneRudesheim class >> fromPmxReader: aReaderScenePmxRudesheim
model: aMikuSurfModel
textures: aTextureArray
file: aReaderPmxFileScenePmxRudesheim [
	^ self new
		initializeFromPmxReader:	aReaderScenePmxRudesheim
		model:	aMikuSurfModel
		textures:	aTextureArray
		file:	aReaderPmxFileScenePmxRudesheim;
		yourself.
]

{ #category : '*Rudesheim-ScenePmx' }
SourceModelSceneRudesheim >> initializeFromPmxReader: aReaderScenePmxRudesheim
model: aMikuSurfModel
textures: aTextureArray
file: aReaderPmxFileScenePmxRudesheim [
	self
		convention:	aReaderScenePmxRudesheim convention;
		parts:
		{
			aReaderScenePmxRudesheim
				partOf:	aMikuSurfModel
				textures:	aTextureArray
				reader:	aReaderPmxFileScenePmxRudesheim
		};
		bones:
		(
			aReaderScenePmxRudesheim
				bonesOf:	aMikuSurfModel
		).
]

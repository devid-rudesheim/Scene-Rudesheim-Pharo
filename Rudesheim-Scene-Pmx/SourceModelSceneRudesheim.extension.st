Extension { #name : 'SourceModelSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
SourceModelSceneRudesheim class >> fromPmxReader: aReaderScenePmxRudesheim
model: aMikuSurfModel
textures: aTextureArray
file: aReaderPmxFileScenePmxRudesheim [
	^ self new
		setFromPmxReader:	aReaderScenePmxRudesheim
		model:	aMikuSurfModel
		textures:	aTextureArray
		file:	aReaderPmxFileScenePmxRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Pmx' }
SourceModelSceneRudesheim >> setFromPmxReader: aReaderScenePmxRudesheim
model: aMikuSurfModel
textures: aTextureArray
file: aReaderPmxFileScenePmxRudesheim [
	convention := aReaderScenePmxRudesheim convention.

	parts :=
	{
		aReaderScenePmxRudesheim
			partOf:	aMikuSurfModel
			textures:	aTextureArray
			reader:	aReaderPmxFileScenePmxRudesheim
	}.

	bones :=
		aReaderScenePmxRudesheim
			bonesOf:	aMikuSurfModel.
]

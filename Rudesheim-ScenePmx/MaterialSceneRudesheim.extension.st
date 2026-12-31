Extension { #name : 'MaterialSceneRudesheim' }

{ #category : '*Rudesheim-ScenePmx' }
MaterialSceneRudesheim class >> fromPmxMaterial: aMikuSurfMaterial
textures: aTextureArray [
	^ self new
		initializeFromPmxMaterial:	aMikuSurfMaterial
		textures:	aTextureArray;
		yourself.
]

{ #category : '*Rudesheim-ScenePmx' }
MaterialSceneRudesheim >> initializeFromPmxMaterial: aMikuSurfMaterial
textures: aTextureArray [
	self
		name:	aMikuSurfMaterial name;
		indexStart:	aMikuSurfMaterial indexStart;
		indexCount:	aMikuSurfMaterial indexCount;
		diffuse:	aMikuSurfMaterial diffuse asArray;
		ambient:	aMikuSurfMaterial ambient asArray;
		edgeColor:	aMikuSurfMaterial edgeColor asArray;
		edgeWidth:	aMikuSurfMaterial edgeSize * 0.025;
		isEdged:
		(
			aMikuSurfMaterial flags
				anyMask:	16
		);
		isDoubleSided:
		(
			aMikuSurfMaterial flags
				anyMask:	1
		);
		baseTextures:
		(
			self
				pmxTexturesAt:	aMikuSurfMaterial textureIndex
				in:	aTextureArray
		);
		sphereTextures:
		(
			self
				pmxTexturesAt:	aMikuSurfMaterial sphereIndex
				in:	aTextureArray
		);
		toonTextures:
		(
			self
				pmxTexturesAt:	aMikuSurfMaterial toonIndex
				in:	aTextureArray
		);
		sphereMode:	aMikuSurfMaterial sphereMode.
]

{ #category : '*Rudesheim-ScenePmx' }
MaterialSceneRudesheim >> pmxTexturesAt: anIndexInteger
in: aTextureArray [
	"none for -1"
	-1 < anIndexInteger
		ifTrue:
		[
			^
			{
				aTextureArray
					at:	anIndexInteger + 1
			}.
		].

	^ #(  ).
]

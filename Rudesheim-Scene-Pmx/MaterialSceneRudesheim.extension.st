Extension { #name : 'MaterialSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
MaterialSceneRudesheim class >> fromPmxMaterial: aMikuSurfMaterial
textures: aTextureArray [
	^ self new
		setFromPmxMaterial:	aMikuSurfMaterial
		textures:	aTextureArray;
		yourself.
]

{ #category : '*Rudesheim-Scene-Pmx' }
MaterialSceneRudesheim >> setFromPmxMaterial: aMikuSurfMaterial
textures: aTextureArray [
	name := aMikuSurfMaterial name.
	indexStart := aMikuSurfMaterial indexStart.
	indexCount := aMikuSurfMaterial indexCount.
	diffuse := aMikuSurfMaterial diffuse asArray.
	ambient := aMikuSurfMaterial ambient asArray.
	edgeColor := aMikuSurfMaterial edgeColor asArray.
	edgeWidth := aMikuSurfMaterial edgeSize * 0.025.

	isEdged :=
		aMikuSurfMaterial flags
			anyMask:	16.

	isDoubleSided :=
		aMikuSurfMaterial flags
			anyMask:	1.

	baseTextures :=
		self
			pmxTexturesAt:	aMikuSurfMaterial textureIndex
			in:	aTextureArray.

	sphereTextures :=
		self
			pmxTexturesAt:	aMikuSurfMaterial sphereIndex
			in:	aTextureArray.

	toonTextures :=
		self
			pmxTexturesAt:	aMikuSurfMaterial toonIndex
			in:	aTextureArray.

	sphereMode := aMikuSurfMaterial sphereMode.
]

{ #category : '*Rudesheim-Scene-Pmx' }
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

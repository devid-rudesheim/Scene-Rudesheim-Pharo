Extension { #name : 'MaterialSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
MaterialSceneRudesheim class >> fromPmxDocument: aDocumentScenePmxRudesheim
indexStart: aStartInteger [
	^ self new
		setFromPmxDocument:	aDocumentScenePmxRudesheim
		indexStart:	aStartInteger;
		yourself.
]

{ #category : '*Rudesheim-Scene-Pmx' }
MaterialSceneRudesheim >> setFromPmxDocument: aDocumentScenePmxRudesheim
indexStart: aStartInteger [
	|
		flags
		textures
		materialClass
	|

	materialClass := self class.
	textures := aDocumentScenePmxRudesheim textures.
	name := aDocumentScenePmxRudesheim nextText.
	"the English name"
	aDocumentScenePmxRudesheim nextText.

	diffuse :=
		aDocumentScenePmxRudesheim
			nextFloats:	4.

	"specular colour and power"
	aDocumentScenePmxRudesheim
		skip:	16.

	ambient :=
		aDocumentScenePmxRudesheim
			nextFloats:	3.

	flags :=
		aDocumentScenePmxRudesheim
			nextUnsigned:	1.

	edgeColor :=
		aDocumentScenePmxRudesheim
			nextFloats:	4.

	edgeWidth := aDocumentScenePmxRudesheim nextFloat * 0.025.

	isEdged :=
		flags
			anyMask:	16.

	isDoubleSided :=
		flags
			anyMask:	1.

	baseTextures :=
		materialClass
			pmxTexturesAt:	aDocumentScenePmxRudesheim nextTextureIndex
			in:	textures.

	sphereTextures :=
		materialClass
			pmxTexturesAt:	aDocumentScenePmxRudesheim nextTextureIndex
			in:	textures.

	sphereMode :=
		aDocumentScenePmxRudesheim
			nextUnsigned:	1.

	toonTextures :=
		materialClass
			pmxTexturesAt:	aDocumentScenePmxRudesheim nextToonTextureIndex
			in:	textures.

	"the memo"
	aDocumentScenePmxRudesheim nextText.
	indexStart := aStartInteger.

	indexCount :=
		aDocumentScenePmxRudesheim
			nextSigned:	4.
]

{ #category : '*Rudesheim-Scene-Pmx' }
MaterialSceneRudesheim >> applyPmxOperator: aSelectorSymbol
values: aValueArray [
	"the 28 numbers of a material morph; only the colours the asset keeps"
	diffuse :=
		self diffuse
			with:
			(
				aValueArray
					first:	4
			)
			collect:
			[ :each :value |
				each
					perform:	aSelectorSymbol
					with:	value.
			].

	ambient :=
		self ambient
			with:
			(
				aValueArray
					copyFrom:	9
					to:	11
			)
			collect:
			[ :each :value |
				each
					perform:	aSelectorSymbol
					with:	value.
			].
]

{ #category : '*Rudesheim-Scene-Pmx' }
MaterialSceneRudesheim class >> pmxTexturesAt: anIndexInteger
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

Extension { #name : 'MaterialSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Gltf' }
MaterialSceneRudesheim class >> fromGltfReader: aReaderSceneGltfRudesheim
definition: aDefinitionDictionary
indexCount: aSizeInteger [
	^ self new
		setFromGltfReader:	aReaderSceneGltfRudesheim
		definition:	aDefinitionDictionary
		indexCount:	aSizeInteger;
		yourself.
]

{ #category : '*Rudesheim-Scene-Gltf' }
MaterialSceneRudesheim >> setFromGltfReader: aReaderSceneGltfRudesheim
definition: aDefinitionDictionary
indexCount: aSizeInteger [
	|
		physical
		alphaMode
	|

	physical :=
		aDefinitionDictionary
			at:	'pbrMetallicRoughness'
			ifAbsent:
			[
				Dictionary new.
			].

	name :=
		aDefinitionDictionary
			at:	'name'
			ifAbsent:
			[
				''.
			].

	indexCount := aSizeInteger.

	diffuse :=
		physical
			at:	'baseColorFactor'
			ifAbsent:
			[
				#( 1 1 1 1 ).
			].

	isDoubleSided :=
		aDefinitionDictionary
			at:	'doubleSided'
			ifAbsent:
			[
				false.
			].

	baseTextures :=
		aReaderSceneGltfRudesheim
			texturesOf:	physical
			key:	'baseColorTexture'.

	normalTextures :=
		aReaderSceneGltfRudesheim
			texturesOf:	aDefinitionDictionary
			key:	'normalTexture'.

	emissiveTextures :=
		aReaderSceneGltfRudesheim
			texturesOf:	aDefinitionDictionary
			key:	'emissiveTexture'.

	ormTextures :=
		aReaderSceneGltfRudesheim
			ormTexturesOf:	aDefinitionDictionary
			physical:	physical.

	metallic :=
		physical
			at:	'metallicFactor'
			ifAbsent:
			[
				1.
			].

	roughness :=
		physical
			at:	'roughnessFactor'
			ifAbsent:
			[
				1.
			].

	emissive :=
		aDefinitionDictionary
			at:	'emissiveFactor'
			ifAbsent:
			[
				#( 0 0 0 ).
			].

	emissiveStrength :=
	(
		(
			aDefinitionDictionary
				at:	'extensions'
				ifAbsent:
				[
					Dictionary new.
				]
		)
			at:	'KHR_materials_emissive_strength'
			ifAbsent:
			[
				Dictionary new.
			]
	)
		at:	'emissiveStrength'
		ifAbsent:
		[
			1.
		].

	alphaMode :=
		aDefinitionDictionary
			at:	'alphaMode'
			ifAbsent:
			[
				'OPAQUE'.
			].

	isMasked := 'MASK' = alphaMode.
	isBlended := 'BLEND' = alphaMode.
]

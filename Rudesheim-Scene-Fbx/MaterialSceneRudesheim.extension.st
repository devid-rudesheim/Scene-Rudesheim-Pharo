Extension { #name : 'MaterialSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Fbx' }
MaterialSceneRudesheim class >> fromFbxReader: aReaderSceneFbxRudesheim
material: aNodeSceneFbxRudesheim
indexCount: aSizeInteger [
	^ self new
		setFromFbxReader:	aReaderSceneFbxRudesheim
		material:	aNodeSceneFbxRudesheim
		indexCount:	aSizeInteger;
		yourself.
]

{ #category : '*Rudesheim-Scene-Fbx' }
MaterialSceneRudesheim >> setFromFbxReader: aReaderSceneFbxRudesheim
material: aNodeSceneFbxRudesheim
indexCount: aSizeInteger [
	"a pictured material takes its colour from the picture alone"
	|
		color
		opacity
		shininess
	|

	name := aNodeSceneFbxRudesheim objectName.
	indexCount := aSizeInteger.

	baseTextures :=
		aReaderSceneFbxRudesheim
			texturesOf:	aNodeSceneFbxRudesheim
			property:	'DiffuseColor'.

	normalTextures :=
		aReaderSceneFbxRudesheim
			texturesOf:	aNodeSceneFbxRudesheim
			property:	'NormalMap'.

	emissiveTextures :=
		aReaderSceneFbxRudesheim
			texturesOf:	aNodeSceneFbxRudesheim
			property:	'EmissiveColor'.

	ormTextures :=
		aReaderSceneFbxRudesheim
			ormTexturesOf:	aNodeSceneFbxRudesheim.

	color := #( 1 1 1 ).

	baseTextures isEmpty
		ifTrue:
		[
			color :=
				aNodeSceneFbxRudesheim
					property:	'DiffuseColor'
					ifAbsent:
					[
						#( 1 1 1 ).
					].
		].

	opacity :=
	(
		aNodeSceneFbxRudesheim
			property:	'Opacity'
			ifAbsent:
			[
				#( 1 ).
			]
	) first.

	diffuse :=
		color asArray
			copyWith:	opacity.

	isBlended := opacity < 1.

	isMasked :=
		aReaderSceneFbxRudesheim
			isLinked:	aNodeSceneFbxRudesheim
			property:	'TransparencyFactor'.

	emissive :=
	(
		aNodeSceneFbxRudesheim
			property:	'EmissiveColor'
			ifAbsent:
			[
				#( 0 0 0 ).
			]
	) asArray.

	emissiveStrength :=
	(
		aNodeSceneFbxRudesheim
			property:	'EmissiveFactor'
			ifAbsent:
			[
				#( 0 ).
			]
	) first.

	ormTextures isEmpty
		ifFalse:
		[
			metallic := 1.
			roughness := 1.
			^ self.
		].

	"Blender writes metallic as it is and roughness as a shininess of ((1 - roughness) * 10) squared"
	metallic :=
	(
		aNodeSceneFbxRudesheim
			property:	'ReflectionFactor'
			ifAbsent:
			[
				#( 0 ).
			]
	) first.

	shininess :=
	(
		aNodeSceneFbxRudesheim
			property:	'Shininess'
			ifAbsent:
			[
				#( 0 ).
			]
	) first.

	roughness :=
		1 - ( shininess sqrt / 10 )
			max:	0.
]

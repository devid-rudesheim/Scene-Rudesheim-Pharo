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

	(
		physical
			includesKey:	'baseColorTexture'
	)
		ifTrue:
		[
			baseTextures :=
			{
				aReaderSceneGltfRudesheim
					texture:
					(
						(
							physical
								at:	'baseColorTexture'
						)
							at:	'index'
					)
			}.
		].
]

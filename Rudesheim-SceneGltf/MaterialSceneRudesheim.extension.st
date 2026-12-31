Extension { #name : 'MaterialSceneRudesheim' }

{ #category : '*Rudesheim-SceneGltf' }
MaterialSceneRudesheim class >> fromGltfReader: aReaderSceneGltfRudesheim
definition: aDefinitionDictionary
indexCount: aSizeInteger [
	^ self new
		initializeFromGltfReader:	aReaderSceneGltfRudesheim
		definition:	aDefinitionDictionary
		indexCount:	aSizeInteger;
		yourself.
]

{ #category : '*Rudesheim-SceneGltf' }
MaterialSceneRudesheim >> initializeFromGltfReader: aReaderSceneGltfRudesheim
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

	self
		name:
		(
			aDefinitionDictionary
				at:	'name'
				ifAbsent:
				[
					''.
				]
		);
		indexCount:	aSizeInteger;
		diffuse:
		(
			physical
				at:	'baseColorFactor'
				ifAbsent:
				[
					#( 1 1 1 1 ).
				]
		);
		isDoubleSided:
		(
			aDefinitionDictionary
				at:	'doubleSided'
				ifAbsent:
				[
					false.
				]
		).

	(
		physical
			includesKey:	'baseColorTexture'
	)
		ifTrue:
		[
			self
				baseTextures:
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

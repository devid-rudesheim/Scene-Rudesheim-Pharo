"
The pictures, read from their files beside the model.
"
Class {
	#name : 'PmxTextureSectionSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TReadWriteSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TReadWriteSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
PmxTextureSectionSceneRudesheim class >> read: aDocumentScenePmxRudesheim [
	^ aDocumentScenePmxRudesheim
		nextCounted:
		[ :each |
			self
				textureAt:
				(
					aDocumentScenePmxRudesheim nextText
						copyReplaceAll:	'\'
						with:	'/'
				)
				in:	aDocumentScenePmxRudesheim folder.
		].
]

{ #category : 'writing' }
PmxTextureSectionSceneRudesheim class >> write: aTextureArray
to: aTargetDocumentScenePmxRudesheim [
	aTargetDocumentScenePmxRudesheim
		textures:	aTextureArray.
]

{ #category : 'reading' }
PmxTextureSectionSceneRudesheim class >> textureAt: aString
in: aFileReference [
	|
		parts
	|

	parts :=
		aString
			splitOn:	$/.

	(
		parts
			includesAny:	#( '' '..' )
	)
		ifTrue:
		[
			self
				error:	'texture outside the model folder'.
		].

	^ Rudesheim Scene Texture
		fromPmxImage:
		(
			(
				parts
					inject:	aFileReference
					into:
					[ :parent :each |
						parent / each.
					]
			)
				binaryReadStreamDo:	#upToEnd
		).
]

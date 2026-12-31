Class {
	#name : 'PmxTextureCoordinateAttributeSceneRudesheim',
	#superclass : 'PmxAttributeSceneRudesheim',
	#category : 'Rudesheim-ScenePmx-Attributes',
	#package : 'Rudesheim-ScenePmx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
PmxTextureCoordinateAttributeSceneRudesheim class >> read: aMikuSurfModel [
	|
		data
		bytes
	|

	data := aMikuSurfModel vertexData.

	bytes :=
		ByteArray
			new:	data size // 36 * 8.

	0
		to:	data size // 36 - 1
		do:
		[ :index |
			bytes
				replaceFrom:	index * 8 + 1
				to:	( index + 1 ) * 8
				with:	data
				startingAt:	index * 36 + 25.
		].

	^ bytes.
]

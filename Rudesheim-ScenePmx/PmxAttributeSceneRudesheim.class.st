"
Takes one attribute out of a MikuSurfModel as the ByteArray of a source part. PMX has no names for its attributes, so there is no key.
"
Class {
	#name : 'PmxAttributeSceneRudesheim',
	#superclass : 'Object',
	#category : 'Rudesheim-ScenePmx-Attributes',
	#package : 'Rudesheim-ScenePmx',
	#tag : 'Attributes'
}

{ #category : 'converting' }
PmxAttributeSceneRudesheim class >> unmirrored: aSourceByteArray
offset: anOffsetInteger [
	"x y z out of the 36 byte vertex of MikuSurfModel, with its mirrored depth turned back"
	|
		bytes
		count
	|

	count := aSourceByteArray size // 36.

	bytes :=
		ByteArray
			new:	count * 12.

	0
		to:	count - 1
		do:
		[ :index |
			bytes
				replaceFrom:	index * 12 + 1
				to:	( index + 1 ) * 12
				with:	aSourceByteArray
				startingAt:	index * 36 + anOffsetInteger + 1.

			bytes
				float32AtOffset:	index * 12 + 8
				put:
				(
					bytes
						float32AtOffset:	index * 12 + 8
				) negated.
		].

	^ bytes.
]

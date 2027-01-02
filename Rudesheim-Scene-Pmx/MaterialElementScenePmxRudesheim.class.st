"
Changes material colours. Applied once while reading, for the morphs the manifest names.
"
Class {
	#name : 'MaterialElementScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TReadWriteSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TReadWriteSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
MaterialElementScenePmxRudesheim class >> read: aDocumentScenePmxRudesheim [
	"{ names of the morphs to apply. the materials it changes. operator. values }"
	|
		material
		operator
		targets
	|

	material := aDocumentScenePmxRudesheim nextMaterialIndex.

	operator :=
		#( #* #+ )
			at:
			(
				aDocumentScenePmxRudesheim
					nextUnsigned:	1
			) + 1.

	targets := aDocumentScenePmxRudesheim materials.

	0 > material
		ifFalse:
		[
			targets :=
			{
				targets
					at:	material + 1
			}.
		].

	^
	{
		aDocumentScenePmxRudesheim appliedMorphNames.
		targets.
		operator.
		aDocumentScenePmxRudesheim
			nextFloats:	28
	}.
]

{ #category : 'writing' }
MaterialElementScenePmxRudesheim class >> write: aChangeArray
to: aMorphScenePmxRudesheim [
	(
		aChangeArray first
			includes:	aMorphScenePmxRudesheim name
	)
		ifFalse:
		[
			^ self.
		].

	aChangeArray second
		do:
		[ :each |
			each
				applyPmxOperator:	aChangeArray third
				values:	aChangeArray fourth.
		].
]

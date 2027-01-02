"
Changes material colours. Applied once while reading, for the morphs the manifest names.
"
Class {
	#name : 'MaterialElementScenePmxRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
MaterialElementScenePmxRudesheim class >> readInto: aMorphScenePmxRudesheim
from: aDocumentScenePmxRudesheim [
	|
		material
		operator
		values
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

	values :=
		aDocumentScenePmxRudesheim
			nextFloats:	28.

	(
		aDocumentScenePmxRudesheim appliedMorphNames
			includes:	aMorphScenePmxRudesheim name
	)
		ifFalse:
		[
			^ self.
		].

	targets := aDocumentScenePmxRudesheim materials.

	material < 0
		ifFalse:
		[
			targets :=
			{
				targets
					at:	material + 1
			}.
		].

	targets
		do:
		[ :each |
			each
				applyPmxOperator:	operator
				values:	values.
		].
]

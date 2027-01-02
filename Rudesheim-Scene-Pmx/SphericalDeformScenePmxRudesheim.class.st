"
SDEF: laid out as two bones, followed by C, R0 and R1.
"
Class {
	#name : 'SphericalDeformScenePmxRudesheim',
	#superclass : 'PairDeformScenePmxRudesheim',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
SphericalDeformScenePmxRudesheim class >> read: aDocumentScenePmxRudesheim [
	^
	(
		super
			read:	aDocumentScenePmxRudesheim
	) ,
	{
		aDocumentScenePmxRudesheim
			nextFloats:	9
	}.
]

{ #category : 'writing' }
SphericalDeformScenePmxRudesheim class >> write: aDeformArray
to: aVerticesScenePmxRudesheim
at: anIndexInteger [
	super
		write:	aDeformArray
		to:	aVerticesScenePmxRudesheim
		at:	anIndexInteger.

	aVerticesScenePmxRudesheim
		addSphericalVertex:	anIndexInteger
		parameters:	aDeformArray third.
]

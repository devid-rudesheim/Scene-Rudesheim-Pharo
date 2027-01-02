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
SphericalDeformScenePmxRudesheim class >> readFrom: aDocumentScenePmxRudesheim [
into: aVerticesScenePmxRudesheim
at: anIndexInteger
	super
		readFrom:	aDocumentScenePmxRudesheim
		into:	aVerticesScenePmxRudesheim
		at:	anIndexInteger.

	aVerticesScenePmxRudesheim
		addSphericalVertex:	anIndexInteger
		parameters:
		(
			aDocumentScenePmxRudesheim
				nextFloats:	9
		).
]

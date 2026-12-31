Extension { #name : 'MaterialSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
MaterialSceneRudesheim >> convertBy: aGeometryConverterSceneRudesheim
from: aFirstIndexInteger [
	"moves the values of the file, still held by the receiver, into the common space"
	|
		convention
	|

	convention := aGeometryConverterSceneRudesheim sourceModel convention.

	self
		indexStart:	self indexStart + aFirstIndexInteger;
		diffuse:
		(
			convention
				color:	self diffuse
		);
		edgeColor:
		(
			convention
				color:	self edgeColor
		);
		edgeWidth:	self edgeWidth * convention unit;
		baseTextures:
		(
			aGeometryConverterSceneRudesheim
				texturesOf:	self baseTextures
		);
		sphereTextures:
		(
			aGeometryConverterSceneRudesheim
				texturesOf:	self sphereTextures
		);
		toonTextures:
		(
			aGeometryConverterSceneRudesheim
				texturesOf:	self toonTextures
		).
]

Extension { #name : 'MaterialSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
MaterialSceneRudesheim >> setConvertedBy: aGeometryConverterSceneRudesheim
from: aFirstIndexInteger [
	"moves the values of the file, still held by the receiver, into the common space"
	|
		convention
	|

	convention := aGeometryConverterSceneRudesheim sourceModel convention.
	indexStart := self indexStart + aFirstIndexInteger.

	diffuse :=
		convention
			color:	self diffuse.

	edgeColor :=
		convention
			color:	self edgeColor.

	edgeWidth := self edgeWidth * convention unit.

	baseTextures :=
		aGeometryConverterSceneRudesheim
			texturesOf:	self baseTextures.

	sphereTextures :=
		aGeometryConverterSceneRudesheim
			texturesOf:	self sphereTextures.

	toonTextures :=
		aGeometryConverterSceneRudesheim
			texturesOf:	self toonTextures.

	emissive :=
		convention
			color:	self emissive.

	normalTextures :=
		aGeometryConverterSceneRudesheim
			texturesOf:	self normalTextures.

	emissiveTextures :=
		aGeometryConverterSceneRudesheim
			texturesOf:	self emissiveTextures.

	ormTextures :=
		aGeometryConverterSceneRudesheim
			texturesOf:	self ormTextures.
]

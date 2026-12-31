Extension { #name : 'GraphicsModelSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
GraphicsModelSceneRudesheim class >> fromSourceModel: aSourceModelSceneRudesheim
geometry: aGeometryConverterSceneRudesheim
physics: aPhysicsConverterSceneRudesheim [
	^ self new
		setFromSourceModel:	aSourceModelSceneRudesheim
		geometry:	aGeometryConverterSceneRudesheim
		physics:	aPhysicsConverterSceneRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Import' }
GraphicsModelSceneRudesheim >> setFromSourceModel: aSourceModelSceneRudesheim
geometry: aGeometryConverterSceneRudesheim
physics: aPhysicsConverterSceneRudesheim [
	name := aSourceModelSceneRudesheim name.
	source := aSourceModelSceneRudesheim source.
	license := aSourceModelSceneRudesheim license.
	contentHash := aSourceModelSceneRudesheim contentHash.
	vertices := aGeometryConverterSceneRudesheim vertices.
	indices := aGeometryConverterSceneRudesheim indices.
	materials := aGeometryConverterSceneRudesheim materials.
	morphs := aGeometryConverterSceneRudesheim morphs.

	skeleton :=
	(
		Rudesheim Scene SkeletonConverter
			sourceModel:	aSourceModelSceneRudesheim
			geometry:	aGeometryConverterSceneRudesheim
	) skeleton.

	bodies :=
		aPhysicsConverterSceneRudesheim
			bodies:	aSourceModelSceneRudesheim bodies.

	joints :=
		aPhysicsConverterSceneRudesheim
			joints:	aSourceModelSceneRudesheim joints.
]

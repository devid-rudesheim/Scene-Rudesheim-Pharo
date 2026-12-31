Extension { #name : 'GraphicsModelSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
GraphicsModelSceneRudesheim class >> fromSourceModel: aSourceModelSceneRudesheim
geometry: aGeometryConverterSceneRudesheim
physics: aPhysicsConverterSceneRudesheim [
	^ self new
		initializeFromSourceModel:	aSourceModelSceneRudesheim
		geometry:	aGeometryConverterSceneRudesheim
		physics:	aPhysicsConverterSceneRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Import' }
GraphicsModelSceneRudesheim >> initializeFromSourceModel: aSourceModelSceneRudesheim
geometry: aGeometryConverterSceneRudesheim
physics: aPhysicsConverterSceneRudesheim [
	self
		name:	aSourceModelSceneRudesheim name;
		source:	aSourceModelSceneRudesheim source;
		license:	aSourceModelSceneRudesheim license;
		contentHash:	aSourceModelSceneRudesheim contentHash;
		vertices:	aGeometryConverterSceneRudesheim vertices;
		indices:	aGeometryConverterSceneRudesheim indices;
		materials:	aGeometryConverterSceneRudesheim materials;
		morphs:	aGeometryConverterSceneRudesheim morphs;
		skeleton:
		(
			Rudesheim Scene SkeletonConverter
				sourceModel:	aSourceModelSceneRudesheim
				geometry:	aGeometryConverterSceneRudesheim
		) skeleton;
		bodies:
		(
			aPhysicsConverterSceneRudesheim
				bodies:	aSourceModelSceneRudesheim bodies
		);
		joints:
		(
			aPhysicsConverterSceneRudesheim
				joints:	aSourceModelSceneRudesheim joints
		).
]

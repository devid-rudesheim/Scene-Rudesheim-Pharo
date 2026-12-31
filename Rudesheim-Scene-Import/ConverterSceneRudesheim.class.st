"
The only place where units, axes, winding, joint numbers and images are converted.
"
Class {
	#name : 'ConverterSceneRudesheim',
	#superclass : 'Object',
	#category : 'Rudesheim-Scene-Import-Convert',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Convert'
}

{ #category : 'converting' }
ConverterSceneRudesheim class >> convert: aSourceModelSceneRudesheim [
	|
		geometry
		physics
	|

	aSourceModelSceneRudesheim bindUnweightedParts.

	geometry :=
		GeometryConverterSceneRudesheim
			on:	aSourceModelSceneRudesheim.

	physics :=
		PhysicsConverterSceneRudesheim
			on:	aSourceModelSceneRudesheim convention.

	^ GraphicsModelSceneRudesheim new
		name:	aSourceModelSceneRudesheim name;
		source:	aSourceModelSceneRudesheim source;
		license:	aSourceModelSceneRudesheim license;
		contentHash:	aSourceModelSceneRudesheim contentHash;
		vertices:	geometry vertices;
		indices:	geometry indices;
		materials:	geometry materials;
		morphs:	geometry morphs;
		skeleton:
		(
			SkeletonConverterSceneRudesheim new
				sourceModel:	aSourceModelSceneRudesheim;
				slotsByBone:	geometry slotsByBone;
				skeleton
		);
		bodies:
		(
			physics
				bodies:	aSourceModelSceneRudesheim bodies
		);
		joints:
		(
			physics
				joints:	aSourceModelSceneRudesheim joints
		);
		yourself.
]

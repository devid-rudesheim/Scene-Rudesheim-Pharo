"
The only place where units, axes, winding, joint numbers and images are converted.
"
Class {
	#name : 'ConverterSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Import-Convert',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Convert'
}

{ #category : 'converting' }
ConverterSceneRudesheim class >> convert: aSourceModelSceneRudesheim [
	|
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	aSourceModelSceneRudesheim bindUnweightedParts.

	^ sceneNamespace GraphicsModel
		fromSourceModel:	aSourceModelSceneRudesheim
		geometry:
		(
			sceneNamespace GeometryConverter
				on:	aSourceModelSceneRudesheim
		)
		physics:
		(
			sceneNamespace PhysicsConverter
				on:	aSourceModelSceneRudesheim convention
		).
]

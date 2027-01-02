"
The key holds until the next one.
"
Class {
	#name : 'StepInterpolationSceneGltfRudesheim',
	#superclass : 'InterpolationSceneGltfRudesheim',
	#category : 'Rudesheim-Scene-Gltf-Animation',
	#package : 'Rudesheim-Scene-Gltf',
	#tag : 'Animation'
}

{ #category : 'accessing' }
StepInterpolationSceneGltfRudesheim class >> key [
	^ 'STEP'.
]

{ #category : 'sampling' }
StepInterpolationSceneGltfRudesheim class >> from: aKeyArray
to: aTargetKeyArray
by: aFractionNumber
over: aSecondsNumber
path: aChannelPathSceneGltfRudesheimClass [
	^ aKeyArray.
]

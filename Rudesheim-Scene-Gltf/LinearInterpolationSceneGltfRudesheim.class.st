"
Straight from one key to the next.
"
Class {
	#name : 'LinearInterpolationSceneGltfRudesheim',
	#superclass : 'InterpolationSceneGltfRudesheim',
	#category : 'Rudesheim-Scene-Gltf-Animation',
	#package : 'Rudesheim-Scene-Gltf',
	#tag : 'Animation'
}

{ #category : 'accessing' }
LinearInterpolationSceneGltfRudesheim class >> key [
	^ 'LINEAR'.
]

{ #category : 'sampling' }
LinearInterpolationSceneGltfRudesheim class >> from: aKeyArray
to: aTargetKeyArray
by: aFractionNumber
over: aSecondsNumber
path: aChannelPathSceneGltfRudesheimClass [
	^ aChannelPathSceneGltfRudesheimClass
		interpolate:	aKeyArray
		to:	aTargetKeyArray
		by:	aFractionNumber.
]

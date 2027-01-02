"
How a channel goes from one key to the next. Each subclass writes its glTF name once, in key.
A key is the run of numbers the file holds for one time.
"
Class {
	#name : 'InterpolationSceneGltfRudesheim',
	#superclass : 'Object',
	#traits : 'TKeyedSceneGltfRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TKeyedSceneGltfRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Gltf-Animation',
	#package : 'Rudesheim-Scene-Gltf',
	#tag : 'Animation'
}

{ #category : 'accessing' }
InterpolationSceneGltfRudesheim class >> all [
	|
		gltfClass
	|

	gltfClass := Rudesheim Scene Gltf.

	^
	{
		gltfClass LinearInterpolation.
		gltfClass StepInterpolation.
		gltfClass CubicSplineInterpolation
	}.
]

{ #category : 'accessing' }
InterpolationSceneGltfRudesheim class >> unknownKeyMessage [
	^ 'unsupported interpolation: '.
]

{ #category : 'accessing' }
InterpolationSceneGltfRudesheim class >> key [
	^ self subclassResponsibility.
]

{ #category : 'sampling' }
InterpolationSceneGltfRudesheim class >> valueOfKey: aKeyArray [
	^ aKeyArray.
]

{ #category : 'sampling' }
InterpolationSceneGltfRudesheim class >> from: aKeyArray
to: aTargetKeyArray
by: aFractionNumber
over: aSecondsNumber
path: aChannelPathSceneGltfRudesheimClass [
	^ self subclassResponsibility.
]

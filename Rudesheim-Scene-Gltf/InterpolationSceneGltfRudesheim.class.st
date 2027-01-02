"
How a channel goes from one key to the next. Each subclass writes its glTF name once, in key.
A key is the run of numbers the file holds for one time.
"
Class {
	#name : 'InterpolationSceneGltfRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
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
InterpolationSceneGltfRudesheim class >> forKey: aString [
	^ self all
		detect:
		[ :each |
			each key = aString.
		]
		ifNone:
		[
			self
				error:	'unsupported interpolation: ' , aString.
		].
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

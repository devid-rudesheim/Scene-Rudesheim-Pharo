"
A Hermite spline. A key holds the tangent coming in, the value and the tangent going out, each as wide as the value.
"
Class {
	#name : 'CubicSplineInterpolationSceneGltfRudesheim',
	#superclass : 'InterpolationSceneGltfRudesheim',
	#category : 'Rudesheim-Scene-Gltf-Animation',
	#package : 'Rudesheim-Scene-Gltf',
	#tag : 'Animation'
}

{ #category : 'accessing' }
CubicSplineInterpolationSceneGltfRudesheim class >> key [
	^ 'CUBICSPLINE'.
]

{ #category : 'sampling' }
CubicSplineInterpolationSceneGltfRudesheim class >> valueOfKey: aKeyArray [
	|
		width
	|

	width := aKeyArray size // 3.

	^ aKeyArray
		copyFrom:	width + 1
		to:	2 * width.
]

{ #category : 'sampling' }
CubicSplineInterpolationSceneGltfRudesheim class >> from: aKeyArray
to: aTargetKeyArray
by: aFractionNumber
over: aSecondsNumber
path: aChannelPathSceneGltfRudesheimClass [
	"the tangents are per second, so they are stretched by the time between the keys"
	|
		width
		squared
		cubed
		start
		outgoing
		end
		incoming
	|

	width := aKeyArray size // 3.
	squared := aFractionNumber * aFractionNumber.
	cubed := squared * aFractionNumber.

	start :=
		self
			valueOfKey:	aKeyArray.

	outgoing :=
		aKeyArray
			copyFrom:	2 * width + 1
			to:	3 * width.

	end :=
		self
			valueOfKey:	aTargetKeyArray.

	incoming :=
		aTargetKeyArray
			copyFrom:	1
			to:	width.

	^ aChannelPathSceneGltfRudesheimClass
		valueFromSpline:
			start * ( 2 * cubed - ( 3 * squared ) + 1 ) +
			(
				outgoing *
				(
					( ( cubed - ( 2 * squared ) + aFractionNumber ) ) * aSecondsNumber
				)
			) + ( end * ( 3 * squared - ( 2 * cubed ) ) ) +
			(
				incoming *
				(
					( ( cubed - squared ) ) * aSecondsNumber
				)
			).
]

Class {
	#name : 'RotationPathSceneGltfRudesheim',
	#superclass : 'ChannelPathSceneGltfRudesheim',
	#category : 'Rudesheim-Scene-Gltf-Animation',
	#package : 'Rudesheim-Scene-Gltf',
	#tag : 'Animation'
}

{ #category : 'accessing' }
RotationPathSceneGltfRudesheim class >> key [
	^ 'rotation'.
]

{ #category : 'accessing' }
RotationPathSceneGltfRudesheim class >> defaultValue [
	^ #( 0 0 0 1 ).
]

{ #category : 'sampling' }
RotationPathSceneGltfRudesheim class >> interpolate: aValueArray
to: aTargetValueArray
by: aFractionNumber [
	|
		quaternionClass
	|

	quaternionClass := Rudesheim Scene Quaternion.

	^
	(
		(
			quaternionClass
				normalized:	aValueArray
		)
			interpolatedTo:
			(
				quaternionClass
					normalized:	aTargetValueArray
			)
			by:	aFractionNumber
	) asArray.
]

{ #category : 'sampling' }
RotationPathSceneGltfRudesheim class >> valueFromSpline: aValueArray [
	"a spline leaves the unit sphere"
	^
	(
		Rudesheim Scene Quaternion
			normalized:	aValueArray
	) asArray.
]

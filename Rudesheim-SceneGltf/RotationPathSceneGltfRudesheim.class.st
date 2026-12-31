Class {
	#name : 'RotationPathSceneGltfRudesheim',
	#superclass : 'ChannelPathSceneGltfRudesheim',
	#category : 'Rudesheim-SceneGltf-Animation',
	#package : 'Rudesheim-SceneGltf',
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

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
	^
	(
		(
			QuaternionSceneRudesheim
				normalized:	aValueArray
		)
			interpolatedTo:
			(
				QuaternionSceneRudesheim
					normalized:	aTargetValueArray
			)
			by:	aFractionNumber
	) asArray.
]

Class {
	#name : 'PmxJointWeightAttributeSceneRudesheim',
	#superclass : 'PmxAttributeSceneRudesheim',
	#category : 'Rudesheim-ScenePmx-Attributes',
	#package : 'Rudesheim-ScenePmx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
PmxJointWeightAttributeSceneRudesheim class >> read: aMikuSurfModel [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	aMikuSurfModel skins size * 16.

	aMikuSurfModel skins
		doWithIndex:
		[ :skin :vertex |
			skin weights
				doWithIndex:
				[ :weight :index |
					bytes
						float32AtOffset:
						(
							( ( vertex - 1 ) ) * 4 + index - 1
						) * 4
						put:	weight asFloat.
				].
		].

	^ bytes.
]

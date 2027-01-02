Class {
	#name : 'PmxJointWeightAttributeSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Attributes',
	#package : 'Rudesheim-Scene-Pmx',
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

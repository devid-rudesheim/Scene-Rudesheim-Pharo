Class {
	#name : 'PmxJointIndexAttributeSceneRudesheim',
	#superclass : 'PmxAttributeSceneRudesheim',
	#category : 'Rudesheim-Scene-Pmx-Attributes',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
PmxJointIndexAttributeSceneRudesheim class >> read: aMikuSurfModel [
	|
		bytes
	|

	bytes :=
		ByteArray
			new:	aMikuSurfModel skins size * 8.

	aMikuSurfModel skins
		doWithIndex:
		[ :skin :vertex |
			skin boneIndices
				doWithIndex:
				[ :bone :index |
					bytes
						unsignedShortAt:
						(
							( ( vertex - 1 ) ) * 4 + index - 1
						) * 2 + 1
						put:
						(
							bone
								max:	0
						).
				].
		].

	^ bytes.
]

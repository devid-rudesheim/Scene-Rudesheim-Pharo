"
A family of classes told apart by the name the file uses. The class side answers them all and each one its key.
"
Trait {
	#name : 'TKeyedSceneGltfRudesheim',
	#category : 'Rudesheim-Scene-Gltf-Animation',
	#package : 'Rudesheim-Scene-Gltf',
	#tag : 'Animation'
}

{ #category : 'accessing' }
TKeyedSceneGltfRudesheim classSide >> forKey: aString [
	^ self all
		detect:
		[ :each |
			each key = aString.
		]
		ifNone:
		[
			self
				error:	self unknownKeyMessage , aString.
		].
]

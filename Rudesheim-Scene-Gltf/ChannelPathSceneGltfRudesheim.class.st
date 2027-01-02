"
One animated property of a node. Each subclass writes its glTF name once, in key.
"
Class {
	#name : 'ChannelPathSceneGltfRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Gltf-Animation',
	#package : 'Rudesheim-Scene-Gltf',
	#tag : 'Animation'
}

{ #category : 'accessing' }
ChannelPathSceneGltfRudesheim class >> all [
	|
		gltfClass
	|

	gltfClass := Rudesheim Scene Gltf.

	^
	{
		gltfClass TranslationPath.
		gltfClass RotationPath.
		gltfClass ScalePath.
		gltfClass WeightsPath
	}.
]

{ #category : 'accessing' }
ChannelPathSceneGltfRudesheim class >> forKey: aString [
	^ self all
		detect:
		[ :each |
			each key = aString.
		]
		ifNone:
		[
			self
				error:	'unknown animation path: ' , aString.
		].
]

{ #category : 'accessing' }
ChannelPathSceneGltfRudesheim class >> key [
	^ self subclassResponsibility.
]

{ #category : 'accessing' }
ChannelPathSceneGltfRudesheim class >> defaultValue [
	^ self subclassResponsibility.
]

{ #category : 'accessing' }
ChannelPathSceneGltfRudesheim class >> valueOf: aDictionary [
	^ aDictionary
		at:	self key
		ifAbsent:
		[
			self defaultValue.
		].
]

{ #category : 'sampling' }
ChannelPathSceneGltfRudesheim class >> interpolate: aValueArray
to: aTargetValueArray
by: aFractionNumber [
	^ ( ( aTargetValueArray - aValueArray ) ) * aFractionNumber + aValueArray.
]

{ #category : 'sampling' }
ChannelPathSceneGltfRudesheim class >> valueFromSpline: aValueArray [
	^ aValueArray.
]

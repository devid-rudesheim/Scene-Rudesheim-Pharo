"
One skin of a file. Its joints follow those of the skins before it, from jointOffset on, and bindPlacement
puts its meshes where its joints are in the bind pose.
"
Class {
	#name : 'SkinSceneGltfRudesheim',
	#superclass : 'Object',
	#instVars : [
		'joints',
		'inverseBinds',
		'bindPlacement',
		'jointOffset'
	],
	#category : 'Rudesheim-Scene-Gltf-Reading',
	#package : 'Rudesheim-Scene-Gltf',
	#tag : 'Reading'
}

{ #category : 'defaults' }
SkinSceneGltfRudesheim >> defaultJoints [
	^ self
		error:	'joints is not set'.
]

{ #category : 'accessing' }
SkinSceneGltfRudesheim >> joints [
	^ joints
		ifNil:
		[
			joints := self defaultJoints.
		].
]

{ #category : 'defaults' }
SkinSceneGltfRudesheim >> defaultInverseBinds [
	^ self
		error:	'inverseBinds is not set'.
]

{ #category : 'accessing' }
SkinSceneGltfRudesheim >> inverseBinds [
	^ inverseBinds
		ifNil:
		[
			inverseBinds := self defaultInverseBinds.
		].
]

{ #category : 'defaults' }
SkinSceneGltfRudesheim >> defaultBindPlacement [
	^ self
		error:	'bindPlacement is not set'.
]

{ #category : 'accessing' }
SkinSceneGltfRudesheim >> bindPlacement [
	^ bindPlacement
		ifNil:
		[
			bindPlacement := self defaultBindPlacement.
		].
]

{ #category : 'defaults' }
SkinSceneGltfRudesheim >> defaultJointOffset [
	^ self
		error:	'jointOffset is not set'.
]

{ #category : 'accessing' }
SkinSceneGltfRudesheim >> jointOffset [
	^ jointOffset
		ifNil:
		[
			jointOffset := self defaultJointOffset.
		].
]

{ #category : 'instance creation' }
SkinSceneGltfRudesheim class >> joints: aNodeArray
inverseBinds: anAffineArray
bindPlacement: aPlacementAffineSceneRudesheim
jointOffset: anOffsetInteger [
	^ self new
		setJoints:	aNodeArray
		inverseBinds:	anAffineArray
		bindPlacement:	aPlacementAffineSceneRudesheim
		jointOffset:	anOffsetInteger;
		yourself.
]

{ #category : 'initialization' }
SkinSceneGltfRudesheim >> setJoints: aNodeArray
inverseBinds: anAffineArray
bindPlacement: aPlacementAffineSceneRudesheim
jointOffset: anOffsetInteger [
	joints := aNodeArray.
	inverseBinds := anAffineArray.
	bindPlacement := aPlacementAffineSceneRudesheim.
	jointOffset := anOffsetInteger.
]

{ #category : 'converting' }
SkinSceneGltfRudesheim >> numberedJoints: aByteArray [
	"the indices of a mesh count within its skin: the bones count through all skins"
	|
		bytesClass
		offset
	|

	bytesClass := Rudesheim Scene Bytes.
	offset := self jointOffset.

	^ bytesClass
		bytesOfShorts:
		(
			(
				bytesClass
					unsignedShortsOf:	aByteArray
			)
				collect:
				[ :each |
					each + offset.
				]
		).
]

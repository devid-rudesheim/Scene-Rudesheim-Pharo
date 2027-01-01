"
Reads one attribute of an FBX mesh as the ByteArray of a source part. A corner holds the number of its value for each attribute, from 0.
"
Trait {
	#name : 'TFbxAttributeSceneRudesheim',
	#category : 'Rudesheim-Scene-Fbx-Attributes',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
TFbxAttributeSceneRudesheim classSide >> read: aMeshSceneFbxRudesheim
corners: anArray [
	^ Rudesheim Scene Bytes
		bytesOfFloats:
		(
			anArray
				flatCollect:
				[ :each |
					self
						valueAt:
						(
							self
								numberOf:	each
						)
						in:	aMeshSceneFbxRudesheim.
				]
		).
]

{ #category : 'reading' }
TFbxAttributeSceneRudesheim classSide >> valueAt: anInteger
in: aMeshSceneFbxRudesheim [
	|
		size
	|

	size := self size.

	^ self
		adjusted:
		(
			(
				self
					valuesIn:	aMeshSceneFbxRudesheim
			)
				copyFrom:	anInteger * size + 1
				to:	anInteger * size + size
		).
]

{ #category : 'reading' }
TFbxAttributeSceneRudesheim classSide >> adjusted: anArray [
	^ anArray.
]

{ #category : 'reading' }
TFbxAttributeSceneRudesheim classSide >> numbersIn: aMeshSceneFbxRudesheim [
	"for each corner of every polygon the number of its value in the layer element"
	|
		sceneNamespace
		element
	|

	sceneNamespace := Rudesheim Scene.

	element :=
		aMeshSceneFbxRudesheim node
			childNamed:	self key.

	^
	(
		element
			valueOf:	sceneNamespace Mapping Fbx recordName
	) Fbx
		cornerNumbersIn:	element
		reference:
		(
			element
				valueOf:	sceneNamespace Reference Fbx recordName
		)
		indexKey:	self indexKey
		count:	aMeshSceneFbxRudesheim vertexIndices size.
]

{ #category : 'accessing' }
TFbxAttributeSceneRudesheim classSide >> key [
	^ self explicitRequirement.
]

{ #category : 'accessing' }
TFbxAttributeSceneRudesheim classSide >> indexKey [
	^ self explicitRequirement.
]

{ #category : 'accessing' }
TFbxAttributeSceneRudesheim classSide >> size [
	^ 3.
]

{ #category : 'accessing' }
TFbxAttributeSceneRudesheim classSide >> valuesIn: aMeshSceneFbxRudesheim [
	^ self explicitRequirement.
]

{ #category : 'accessing' }
TFbxAttributeSceneRudesheim classSide >> numberOf: anArray [
	"the number of this attribute among those of a corner"
	^ self explicitRequirement.
]

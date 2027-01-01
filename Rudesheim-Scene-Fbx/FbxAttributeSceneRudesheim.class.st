"
Reads one attribute of an FBX mesh as the ByteArray of a source part. A corner holds the number of its value for each attribute, from 0.
"
Class {
	#name : 'FbxAttributeSceneRudesheim',
	#superclass : 'Object',
	#category : 'Rudesheim-Scene-Fbx-Attributes',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Attributes'
}

{ #category : 'reading' }
FbxAttributeSceneRudesheim class >> read: aMeshSceneFbxRudesheim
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
FbxAttributeSceneRudesheim class >> valueAt: anInteger
in: aMeshSceneFbxRudesheim [
	|
		size
	|

	size := self size.

	^
	(
		self
			valuesIn:	aMeshSceneFbxRudesheim
	)
		copyFrom:	anInteger * size + 1
		to:	anInteger * size + size.
]

{ #category : 'reading' }
FbxAttributeSceneRudesheim class >> numbersIn: aMeshSceneFbxRudesheim [
	"for each corner of every polygon the number of its value in the layer element"
	|
		element
		cornerCount
	|

	element :=
		aMeshSceneFbxRudesheim node
			childNamed:	self key.

	(
		element
			valueOf:	'MappingInformationType'
	) = 'ByPolygonVertex'
		ifFalse:
		[
			Error
				signal:	self key , ' is not given by polygon vertex'.
		].

	cornerCount := aMeshSceneFbxRudesheim vertexIndices size.

	(
		element
			valueOf:	'ReferenceInformationType'
	) = 'Direct'
		ifTrue:
		[
			^
			(
				0
					to:	cornerCount - 1
			) asArray.
		].

	^ element
		valueOf:	self indexKey.
]

{ #category : 'accessing' }
FbxAttributeSceneRudesheim class >> key [
	^ self subclassResponsibility.
]

{ #category : 'accessing' }
FbxAttributeSceneRudesheim class >> indexKey [
	^ self subclassResponsibility.
]

{ #category : 'accessing' }
FbxAttributeSceneRudesheim class >> size [
	^ 3.
]

{ #category : 'accessing' }
FbxAttributeSceneRudesheim class >> valuesIn: aMeshSceneFbxRudesheim [
	^ self subclassResponsibility.
]

{ #category : 'accessing' }
FbxAttributeSceneRudesheim class >> numberOf: anArray [
	"the number of this attribute among those of a corner"
	^ self subclassResponsibility.
]

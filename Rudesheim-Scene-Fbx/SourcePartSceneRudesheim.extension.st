Extension { #name : 'SourcePartSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Fbx' }
SourcePartSceneRudesheim class >> fromFbxMesh: aMeshSceneFbxRudesheim
corners: aCollection
placement: anAffineSceneRudesheim
material: aMaterialSceneRudesheim [
	^ self new
		setFromFbxMesh:	aMeshSceneFbxRudesheim
		corners:	aCollection
		placement:	anAffineSceneRudesheim
		material:	aMaterialSceneRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Fbx' }
SourcePartSceneRudesheim >> setFromFbxMesh: aMeshSceneFbxRudesheim
corners: aCollection
placement: anAffineSceneRudesheim
material: aMaterialSceneRudesheim [
	"corners that share position, normal and texture coordinate become one vertex"
	|
		numbers
		vertices
		order
	|

	numbers := Dictionary new.
	vertices := OrderedCollection new.

	order :=
		aCollection asArray
			collect:
			[ :each |
				numbers
					at:	each
					ifAbsentPut:
					[
						vertices
							add:	each.

						vertices size - 1.
					].
			].

	placement := anAffineSceneRudesheim.

	self
		writeAttributes:	Rudesheim Scene Attribute geometric
		reading:
		[ :each |
			each Fbx
				read:	aMeshSceneFbxRudesheim
				corners:	vertices asArray.
		].

	indices :=
		Rudesheim Scene Bytes
			bytesOfIntegers:	order.

	materials :=
	{
		aMaterialSceneRudesheim
	}.
]

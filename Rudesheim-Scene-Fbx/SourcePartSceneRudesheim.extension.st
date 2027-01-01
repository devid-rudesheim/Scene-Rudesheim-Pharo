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

	Rudesheim Scene Attribute geometric
		do:
		[ :each |
			each SourcePart
				write:
				(
					each Fbx
						read:	aMeshSceneFbxRudesheim
						corners:	vertices asArray
				)
				to:	self.
		].

	indices :=
		Rudesheim Scene Bytes
			bytesOfIntegers:	order.

	materials :=
	{
		aMaterialSceneRudesheim
	}.
]

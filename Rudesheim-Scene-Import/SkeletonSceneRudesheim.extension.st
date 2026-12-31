Extension { #name : 'SkeletonSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
SkeletonSceneRudesheim class >> fromConverter: aSkeletonConverterSceneRudesheim [
	^ self new
		setFromConverter:	aSkeletonConverterSceneRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Import' }
SkeletonSceneRudesheim >> setFromConverter: aSkeletonConverterSceneRudesheim [
	|
		bytesClass
		bones
		rests
		slotsByBone
	|

	bytesClass := Rudesheim Scene Bytes.
	bones := aSkeletonConverterSceneRudesheim sourceModel bones.

	rests :=
		bones
			collect:
			[ :each |
				aSkeletonConverterSceneRudesheim
					restOf:	each.
			].

	slotsByBone := aSkeletonConverterSceneRudesheim slotsByBone.

	names :=
		bones
			collect:
			[ :each |
				each name.
			].

	parents :=
		bytesClass
			bytesOfSignedIntegers:
			(
				bones
					collect:
					[ :each |
						each parent.
					]
			).

	heads :=
		bytesClass
			bytesOfFloats:
			(
				rests
					flatCollect:
					[ :each |
						each first.
					]
			).

	rotations :=
		bytesClass
			bytesOfFloats:
			(
				rests
					flatCollect:
					[ :each |
						each second asArray.
					]
			).

	jointSlots :=
		bytesClass
			bytesOfSignedIntegers:
			(
				(
					0
						to:	bones size - 1
				)
					collect:
					[ :each |
						slotsByBone
							at:	each
							ifAbsent:
							[
								-1.
							].
					]
			).

	inverseBindMatrices :=
		bytesClass
			bytesOfFloats:
			(
				(
					slotsByBone associations
						asSortedCollection:
						[ :left :right |
							left value < right value.
						]
				) asArray
					flatCollect:
					[ :each |
						|
							rest
						|

						rest :=
							rests
								at:	each key + 1.

						(
							rest second
								asAffineWithTranslation:	rest first
						) inverse rows.
					]
			).
]

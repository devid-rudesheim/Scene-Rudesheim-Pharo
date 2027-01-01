Extension { #name : 'ConventionSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Fbx' }
ConventionSceneRudesheim class >> unit: aNumber
isColorLinear: aBoolean [
	^ self new
		setUnit:	aNumber
		isColorLinear:	aBoolean;
		yourself.
]

{ #category : '*Rudesheim-Scene-Fbx' }
ConventionSceneRudesheim >> setUnit: aNumber
isColorLinear: aBoolean [
	unit := aNumber.
	isColorLinear := aBoolean.
]

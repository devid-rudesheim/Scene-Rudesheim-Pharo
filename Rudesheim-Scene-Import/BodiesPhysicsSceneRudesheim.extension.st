Extension { #name : 'BodiesPhysicsSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
BodiesPhysicsSceneRudesheim >> convertBy: aPhysicsConverterSceneRudesheim [
	self
		sizes:
		(
			aPhysicsConverterSceneRudesheim
				vectors:	self sizes
				times:	aPhysicsConverterSceneRudesheim convention unit
		);
		positions:
		(
			aPhysicsConverterSceneRudesheim
				points:	self positions
		);
		rotations:
		(
			aPhysicsConverterSceneRudesheim
				rotations:	self rotations
		).
]

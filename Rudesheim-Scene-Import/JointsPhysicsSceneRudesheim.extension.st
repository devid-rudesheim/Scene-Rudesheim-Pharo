Extension { #name : 'JointsPhysicsSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
JointsPhysicsSceneRudesheim >> convertBy: aPhysicsConverterSceneRudesheim [
	|
		unit
		sign
		translation
		rotation
	|

	unit := aPhysicsConverterSceneRudesheim convention unit.
	sign := aPhysicsConverterSceneRudesheim mirrorSign.

	translation :=
		aPhysicsConverterSceneRudesheim
			limitFrom:	self translationLower
			to:	self translationUpper
			factors:
			{
				unit.
				unit.
				( sign * unit )
			}.

	rotation :=
		aPhysicsConverterSceneRudesheim
			limitFrom:	self rotationLower
			to:	self rotationUpper
			factors:
			{
				sign.
				sign.
				1
			}.

	self
		positions:
		(
			aPhysicsConverterSceneRudesheim
				points:	self positions
		);
		rotations:
		(
			aPhysicsConverterSceneRudesheim
				rotations:	self rotations
		);
		translationLower:	translation first;
		translationUpper:	translation second;
		rotationLower:	rotation first;
		rotationUpper:	rotation second.
]

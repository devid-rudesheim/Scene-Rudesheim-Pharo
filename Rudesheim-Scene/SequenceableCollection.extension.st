Extension { #name : 'SequenceableCollection' }

{ #category : '*Rudesheim-Scene' }
SequenceableCollection >> crossRudesheim: anArray [
	"the cross product of two 3D vectors.
	Written by component: rotations call this for every bone and atAll: is five times slower"
	^
	{
		( self second * anArray third - ( self third * anArray second ) ).
		( self third * anArray first - ( self first * anArray third ) ).
		( self first * anArray second - ( self second * anArray first ) )
	}.
]

{ #category : '*Rudesheim-Scene' }
SequenceableCollection >> lengthRudesheim [
	^ self squared sum sqrt.
]

{ #category : '*Rudesheim-Scene' }
SequenceableCollection >> normalizedRudesheim [
	"a zero vector has no direction and stays as it is"
	|
		length
	|

	length := self lengthRudesheim.

	length < 1.0e-12
		ifTrue:
		[
			^ self.
		].

	^ self / length.
]

{ #category : '*Rudesheim-Scene' }
SequenceableCollection >> angleRudesheim: anArray [
	"the angle in radians between two unit vectors"
	^
	(
		(
			( self * anArray ) sum
				max:	-1
		)
			min:	1
	) arcCos.
]

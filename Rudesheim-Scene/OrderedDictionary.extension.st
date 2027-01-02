Extension { #name : 'OrderedDictionary' }

{ #category : '*Rudesheim-Scene' }
OrderedDictionary >> addRudesheim: anObject
kind: aKindString [
	"keeps anObject under its name. A second one of the same name is a mistake, not a replacement"
	|
		name
	|

	name := anObject name.

	(
		self
			includesKey:	name
	)
		ifTrue:
		[
			self
				error:	'two ' , aKindString , ' are named ' , name.
		].

	self
		at:	name
		put:	anObject.
]

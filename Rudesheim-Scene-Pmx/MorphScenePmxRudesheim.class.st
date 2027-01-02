"
offsets holds { vertex index. x. y. z }; groupEntries holds { morph index. weight }.
"
Class {
	#name : 'MorphScenePmxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'groupEntries',
		'offsets'
	],
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'instance creation' }
MorphScenePmxRudesheim class >> readFrom: aDocumentScenePmxRudesheim [
	^ self new
		setFromDocument:	aDocumentScenePmxRudesheim;
		yourself.
]

{ #category : 'instance creation' }
MorphScenePmxRudesheim class >> named: aNameString
offsets: anOffsetCollection [
	^ self new
		setName:	aNameString
		offsets:	anOffsetCollection;
		yourself.
]

{ #category : 'accessing' }
MorphScenePmxRudesheim class >> elementTypes [
	"the position is the PMX kind code"
	|
		pmxClass
		coordinate
	|

	pmxClass := Rudesheim Scene PMX.
	coordinate := pmxClass CoordinateElement.

	^
	{
		pmxClass GroupElement.
		pmxClass VertexElement.
		pmxClass BoneElement.
		coordinate.
		coordinate.
		coordinate.
		coordinate.
		coordinate.
		pmxClass MaterialElement
	}.
]

{ #category : 'defaults' }
MorphScenePmxRudesheim >> defaultName [
	^ ''.
]

{ #category : 'accessing' }
MorphScenePmxRudesheim >> name [
	^ name
		ifNil:
		[
			name := self defaultName.
		].
]

{ #category : 'defaults' }
MorphScenePmxRudesheim >> defaultGroupEntries [
	^ OrderedCollection new.
]

{ #category : 'accessing' }
MorphScenePmxRudesheim >> groupEntries [
	^ groupEntries
		ifNil:
		[
			groupEntries := self defaultGroupEntries.
		].
]

{ #category : 'defaults' }
MorphScenePmxRudesheim >> defaultOffsets [
	^ OrderedCollection new.
]

{ #category : 'accessing' }
MorphScenePmxRudesheim >> offsets [
	^ offsets
		ifNil:
		[
			offsets := self defaultOffsets.
		].
]

{ #category : 'initialization' }
MorphScenePmxRudesheim >> setName: aNameString
offsets: anOffsetCollection [
	name := aNameString.
	offsets := anOffsetCollection.
]

{ #category : 'initialization' }
MorphScenePmxRudesheim >> setFromDocument: aDocumentScenePmxRudesheim [
	|
		elementType
	|

	name := aDocumentScenePmxRudesheim nextText.
	"the English name and the panel"
	aDocumentScenePmxRudesheim nextText.

	aDocumentScenePmxRudesheim
		skip:	1.

	elementType :=
		self class elementTypes
			at:
			(
				aDocumentScenePmxRudesheim
					nextUnsigned:	1
			) + 1.

	(
		aDocumentScenePmxRudesheim
			nextSigned:	4
	)
		timesRepeat:
		[
			elementType
				readInto:	self
				from:	aDocumentScenePmxRudesheim.
		].
]

{ #category : 'converting' }
MorphScenePmxRudesheim >> expandedAmong: aMorphArray [
	"the vertex moves of this morph, or of the morphs of its group, summed per vertex"
	|
		parts
		total
	|

	parts :=
		self groupEntries
			select:
			[ :each |
				each first
					between:	0
					and:	aMorphArray size - 1.
			]
			thenCollect:
			[ :each |
				{
					aMorphArray
						at:	each first + 1.
					each second
				}.
			].

	self groupEntries isEmpty
		ifTrue:
		[
			parts :=
			{
				{
					self.
					1
				}
			}.
		].

	total := OrderedDictionary new.

	parts
		do:
		[ :part |
			part first offsets
				do:
				[ :offset |
					|
						sum
					|

					sum :=
						total
							at:	offset first
							ifAbsentPut:
							[
								{
									0.
									0.
									0
								} copy.
							].

					1
						to:	3
						do:
						[ :axis |
							sum
								at:	axis
								put:
								(
									sum
										at:	axis
								) +
								(
									(
										offset
											at:	axis + 1
									) * part second
								).
						].
				].
		].

	^ self class
		named:	self name
		offsets:
		(
			total associations
				collect:
				[ :each |
					{
						each key
					} , each value.
				]
		).
]

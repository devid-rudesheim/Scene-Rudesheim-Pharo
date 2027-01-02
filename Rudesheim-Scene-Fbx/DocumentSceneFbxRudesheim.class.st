"
A binary FBX file of a version before 7500, read into records.
"
Class {
	#name : 'DocumentSceneFbxRudesheim',
	#superclass : 'ByteStreamSceneRudesheim',
	#instVars : [
		'root',
		'propertyTypes',
		'source'
	],
	#category : 'Rudesheim-Scene-Fbx-Document',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Document'
}

{ #category : 'instance creation' }
DocumentSceneFbxRudesheim class >> onFile: aFileReference
source: aSourceReaderSceneFbxRudesheim [
	^ self
		onBytes:
		(
			aFileReference
				binaryReadStreamDo:
				[ :stream |
					stream upToEnd.
				]
		)
		source:	aSourceReaderSceneFbxRudesheim.
]

{ #category : 'instance creation' }
DocumentSceneFbxRudesheim class >> onBytes: aByteArray
source: aSourceReaderSceneFbxRudesheim [
	^ self new
		setBytes:	aByteArray
		source:	aSourceReaderSceneFbxRudesheim;
		yourself.
]

{ #category : 'initialization' }
DocumentSceneFbxRudesheim >> setBytes: aByteArray
source: aSourceReaderSceneFbxRudesheim [
	bytes := aByteArray.
	source := aSourceReaderSceneFbxRudesheim.
]

{ #category : 'accessing' }
DocumentSceneFbxRudesheim >> defaultSource [
	^ self
		error:	'source is not set'.
]

{ #category : 'accessing' }
DocumentSceneFbxRudesheim >> source [
	^ source
		ifNil:
		[
			source := self defaultSource.
		].
]

{ #category : 'defaults' }
DocumentSceneFbxRudesheim >> defaultPropertyTypes [
	^ Rudesheim Scene Fbx Property byCode.
]

{ #category : 'accessing' }
DocumentSceneFbxRudesheim >> propertyTypes [
	^ propertyTypes
		ifNil:
		[
			propertyTypes := self defaultPropertyTypes.
		].
]

{ #category : 'defaults' }
DocumentSceneFbxRudesheim >> defaultRoot [
	^ self readRoot.
]

{ #category : 'accessing' }
DocumentSceneFbxRudesheim >> root [
	^ root
		ifNil:
		[
			root := self defaultRoot.
		].
]

{ #category : 'accessing' }
DocumentSceneFbxRudesheim >> objectsNamed: aString [
	^
	(
		self root
			childNamed:	'Objects'
	)
		childrenNamed:	aString.
]

{ #category : 'accessing' }
DocumentSceneFbxRudesheim >> connections [
	"each one: kind, child id, parent id and, for OP, the property of the parent"
	^
	(
		(
			self root
				childNamed:	'Connections'
		)
			childrenNamed:	'C'
	)
		collect:
		[ :each |
			each properties.
		].
]

{ #category : 'accessing' }
DocumentSceneFbxRudesheim >> setting: aString
ifAbsent: aBlockClosure [
	^
	(
		(
			self root
				childrenNamed:	'GlobalSettings'
		)
			flatCollect:
			[ :each |
				each
					property:	aString
					ifAbsent:
					[
						#(  ).
					].
			]
	)
		ifEmpty:	aBlockClosure
		ifNotEmpty:
		[ :values |
			values first.
		].
]

{ #category : 'reading' }
DocumentSceneFbxRudesheim >> readRoot [
	|
		version
		nodes
	|

	(
		self bytes
			first:	18
	) asString = 'Kaydara FBX Binary'
		ifFalse:
		[
			self
				error:	'not a binary FBX file'.
		].

	position := 23.

	version :=
		self
			nextUnsigned:	4.

	version < 7500
		ifFalse:
		[
			self
				error:	'FBX version ' , version printString , ' is not supported'.
		].

	nodes := OrderedCollection new.

	self
		nextNodeInto:	nodes.

	^ Rudesheim Scene Fbx Node
		name:	'root'
		properties:	#(  )
		children:	nodes.
]

{ #category : 'private' }
DocumentSceneFbxRudesheim >> nextNodeInto: anOrderedCollection [
	"reads records up to the empty one that ends a list"
	|
		end
		count
		name
		properties
		children
	|

	[
		end :=
			self
				nextUnsigned:	4.

		count :=
			self
				nextUnsigned:	4.

		self
			nextUnsigned:	4.

		name :=
		(
			self
				next:
				(
					self
						nextUnsigned:	1
				)
		) asString.

		end = 0.
	]
		whileFalse:
		[
			properties :=
				self
					nextProperties:	count
					named:	name.

			children := OrderedCollection new.

			self position < end
				ifTrue:
				[
					self
						nextNodeInto:	children.
				].

			position := end.

			anOrderedCollection
				add:
				(
					Rudesheim Scene Fbx Node
						name:	name
						properties:	properties
						children:	children
				).
		].
]

{ #category : 'reading' }
DocumentSceneFbxRudesheim >> nextProperties: anInteger
named: aNameString [
	"the strings of a record that has values in the source are replaced by them"
	|
		properties
		source
		values
	|

	properties :=
	(
		1
			to:	anInteger
	) asArray
		collect:
		[ :each |
			self nextProperty.
		].

	source := self source.

	values :=
		source values
			at:	aNameString
			ifAbsent:
			[
				^ properties.
			].

	^ properties
		collect:
		[ :each |
			values
				at:	each
				ifAbsent:
				[
					source unsupported
						text:	each.
				].
		].
]

{ #category : 'private' }
DocumentSceneFbxRudesheim >> nextProperty [
	|
		code
		type
	|

	code :=
	(
		self
			nextUnsigned:	1
	) asCharacter.

	type :=
		self propertyTypes
			at:	code
			ifAbsent:
			[
				self
					error:	'unknown FBX property type ' , code asString.
			].

	^ type
		valueFrom:	self.
]

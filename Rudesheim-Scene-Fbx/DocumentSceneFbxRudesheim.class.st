"
A binary FBX file of a version before 7500, read into records.
"
Class {
	#name : 'DocumentSceneFbxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'bytes',
		'position',
		'root'
	],
	#category : 'Rudesheim-Scene-Fbx-Document',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Document'
}

{ #category : 'instance creation' }
DocumentSceneFbxRudesheim class >> onFile: aFileReference [
	^ self
		onBytes:
		(
			aFileReference
				binaryReadStreamDo:
				[ :stream |
					stream upToEnd.
				]
		).
]

{ #category : 'instance creation' }
DocumentSceneFbxRudesheim class >> onBytes: aByteArray [
	^ self new
		setBytes:	aByteArray;
		yourself.
]

{ #category : 'initialization' }
DocumentSceneFbxRudesheim >> setBytes: aByteArray [
	bytes := aByteArray.
]

{ #category : 'defaults' }
DocumentSceneFbxRudesheim >> defaultBytes [
	^ self
		error:	'bytes is not set'.
]

{ #category : 'accessing' }
DocumentSceneFbxRudesheim >> bytes [
	^ bytes
		ifNil:
		[
			bytes := self defaultBytes.
		].
]

{ #category : 'defaults' }
DocumentSceneFbxRudesheim >> defaultPosition [
	^ 0.
]

{ #category : 'accessing' }
DocumentSceneFbxRudesheim >> position [
	^ position
		ifNil:
		[
			position := self defaultPosition.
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
	(
		self root
			childrenNamed:	'GlobalSettings'
	)
		do:
		[ :each |
			^
			(
				each
					property:	aString
					ifAbsent:
					[
						^ aBlockClosure value.
					]
			) first.
		].

	^ aBlockClosure value.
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
			Error
				signal:	'not a binary FBX file'.
		].

	position := 23.
	version := self nextUint32.

	version < 7500
		ifFalse:
		[
			Error
				signal:	'FBX version ' , version printString , ' is not supported'.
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
		end := self nextUint32.
		count := self nextUint32.
		self nextUint32.

		name :=
		(
			self
				nextBytes:	self nextByte
		) asString.

		end = 0.
	]
		whileFalse:
		[
			properties :=
			(
				1
					to:	count
			) asArray
				collect:
				[ :each |
					self nextProperty.
				].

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

{ #category : 'private' }
DocumentSceneFbxRudesheim >> nextProperty [
	|
		type
	|

	type := self nextByte asCharacter.

	type = $C
		ifTrue:
		[
			^ self nextByte ~= 0.
		].

	type = $Y
		ifTrue:
		[
			^
			(
				self
					nextBytes:	2
			)
				signedShortAt:	1.
		].

	type = $I
		ifTrue:
		[
			^
			(
				self
					nextBytes:	4
			)
				signedLongAt:	1.
		].

	type = $L
		ifTrue:
		[
			^
			(
				self
					nextBytes:	8
			)
				signedLongLongAt:	1.
		].

	type = $F
		ifTrue:
		[
			^
			(
				self
					nextBytes:	4
			)
				float32AtOffset:	0.
		].

	type = $D
		ifTrue:
		[
			^
			(
				self
					nextBytes:	8
			)
				doubleAt:	1.
		].

	type = $S
		ifTrue:
		[
			^
			(
				self
					nextBytes:	self nextUint32
			) asString.
		].

	type = $R
		ifTrue:
		[
			^ self
				nextBytes:	self nextUint32.
		].

	type = $d
		ifTrue:
		[
			^ self
				nextArrayOfSize:	8
				read:
				[ :data :offset |
					data
						doubleAt:	offset + 1.
				].
		].

	type = $f
		ifTrue:
		[
			^ self
				nextArrayOfSize:	4
				read:
				[ :data :offset |
					data
						float32AtOffset:	offset.
				].
		].

	type = $i
		ifTrue:
		[
			^ self
				nextArrayOfSize:	4
				read:
				[ :data :offset |
					data
						signedLongAt:	offset + 1.
				].
		].

	type = $l
		ifTrue:
		[
			^ self
				nextArrayOfSize:	8
				read:
				[ :data :offset |
					data
						signedLongLongAt:	offset + 1.
				].
		].

	type = $b
		ifTrue:
		[
			^ self
				nextArrayOfSize:	1
				read:
				[ :data :offset |
					data
						at:	offset + 1.
				].
		].

	^ Error
		signal:	'unknown FBX property type ' , type asString.
]

{ #category : 'private' }
DocumentSceneFbxRudesheim >> nextArrayOfSize: aSizeInteger
read: aBlockClosure [
	|
		count
		isDeflated
		data
	|

	count := self nextUint32.
	isDeflated := self nextUint32 = 1.

	data :=
		self
			nextBytes:	self nextUint32.

	isDeflated
		ifTrue:
		[
			data :=
			(
				ZLibReadStream
					on:	data
			) upToEnd asByteArray.
		].

	^
	(
		0
			to:	count - 1
	) asArray
		collect:
		[ :each |
			aBlockClosure
				value:	data
				value:	each * aSizeInteger.
		].
]

{ #category : 'private' }
DocumentSceneFbxRudesheim >> nextByte [
	|
		byte
	|

	byte :=
		self bytes
			at:	self position + 1.

	position := self position + 1.
	^ byte.
]

{ #category : 'private' }
DocumentSceneFbxRudesheim >> nextBytes: aSizeInteger [
	|
		answer
	|

	answer :=
		self bytes
			copyFrom:	self position + 1
			to:	self position + aSizeInteger.

	position := self position + aSizeInteger.
	^ answer.
]

{ #category : 'private' }
DocumentSceneFbxRudesheim >> nextUint32 [
	^
	(
		self
			nextBytes:	4
	)
		unsignedLongAt:	1.
]

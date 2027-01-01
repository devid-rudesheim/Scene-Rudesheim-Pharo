"
One record of a binary FBX file: its name, its property values and the records inside it.
"
Class {
	#name : 'NodeSceneFbxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'properties',
		'children'
	],
	#category : 'Rudesheim-Scene-Fbx-Document',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Document'
}

{ #category : 'instance creation' }
NodeSceneFbxRudesheim class >> name: aString
properties: anArray
children: aCollection [
	^ self new
		setName:	aString
		properties:	anArray
		children:	aCollection;
		yourself.
]

{ #category : 'initialization' }
NodeSceneFbxRudesheim >> setName: aString
properties: anArray
children: aCollection [
	name := aString.
	properties := anArray.
	children := aCollection.
]

{ #category : 'defaults' }
NodeSceneFbxRudesheim >> defaultName [
	^ self
		error:	'name is not set'.
]

{ #category : 'accessing' }
NodeSceneFbxRudesheim >> name [
	^ name
		ifNil:
		[
			name := self defaultName.
		].
]

{ #category : 'defaults' }
NodeSceneFbxRudesheim >> defaultProperties [
	^ self
		error:	'properties is not set'.
]

{ #category : 'accessing' }
NodeSceneFbxRudesheim >> properties [
	^ properties
		ifNil:
		[
			properties := self defaultProperties.
		].
]

{ #category : 'defaults' }
NodeSceneFbxRudesheim >> defaultChildren [
	^ self
		error:	'children is not set'.
]

{ #category : 'accessing' }
NodeSceneFbxRudesheim >> children [
	^ children
		ifNil:
		[
			children := self defaultChildren.
		].
]

{ #category : 'accessing' }
NodeSceneFbxRudesheim >> childrenNamed: aString [
	^ self children
		select:
		[ :each |
			each name = aString.
		].
]

{ #category : 'accessing' }
NodeSceneFbxRudesheim >> childNamed: aString [
	^ self children
		detect:
		[ :each |
			each name = aString.
		]
		ifNone:
		[
			Error
				signal:	'no ' , aString , ' inside the FBX record ' , self name.
		].
]

{ #category : 'accessing' }
NodeSceneFbxRudesheim >> valuesOf: aString [
	"the values of the child record of that name"
	^
	(
		self
			childNamed:	aString
	) properties.
]

{ #category : 'accessing' }
NodeSceneFbxRudesheim >> valueOf: aString [
	^
	(
		self
			valuesOf:	aString
	) first.
]

{ #category : 'accessing' }
NodeSceneFbxRudesheim >> id [
	^ self properties first.
]

{ #category : 'accessing' }
NodeSceneFbxRudesheim >> objectName [
	"FBX keeps name, zero, one and class in one string"
	^
	(
		self properties second
			copyUpTo:	Character null
	) asByteArray utf8Decoded.
]

{ #category : 'accessing' }
NodeSceneFbxRudesheim >> property: aString
ifAbsent: aBlockClosure [
	"the values of an entry of Properties70"
	(
		self
			childrenNamed:	'Properties70'
	)
		do:
		[ :block |
			(
				block
					childrenNamed:	'P'
			)
				do:
				[ :each |
					each properties first = aString
						ifTrue:
						[
							^ each properties
								allButFirst:	4.
						].
				].
		].

	^ aBlockClosure value.
]

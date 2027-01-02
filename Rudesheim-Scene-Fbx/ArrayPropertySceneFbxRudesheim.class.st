"
An array of numbers of one type, possibly deflated.
"
Class {
	#name : 'ArrayPropertySceneFbxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'element'
	],
	#category : 'Rudesheim-Scene-Fbx-Property',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Property'
}

{ #category : 'instance creation' }
ArrayPropertySceneFbxRudesheim class >> element: anElementPropertySceneFbxRudesheim [
	^ self new
		setElement:	anElementPropertySceneFbxRudesheim;
		yourself.
]

{ #category : 'initialization' }
ArrayPropertySceneFbxRudesheim >> setElement: anElementPropertySceneFbxRudesheim [
	element := anElementPropertySceneFbxRudesheim.
]

{ #category : 'defaults' }
ArrayPropertySceneFbxRudesheim >> defaultElement [
	^ self
		error:	'element is not set'.
]

{ #category : 'accessing' }
ArrayPropertySceneFbxRudesheim >> element [
	^ element
		ifNil:
		[
			element := self defaultElement.
		].
]

{ #category : 'reading' }
ArrayPropertySceneFbxRudesheim >> valueFrom: aDocumentSceneFbxRudesheim [
	|
		count
		isDeflated
		data
		type
		width
	|

	count :=
		aDocumentSceneFbxRudesheim
			nextUnsigned:	4.

	isDeflated :=
	(
		aDocumentSceneFbxRudesheim
			nextUnsigned:	4
	) = 1.

	data :=
		aDocumentSceneFbxRudesheim
			next:
			(
				aDocumentSceneFbxRudesheim
					nextUnsigned:	4
			).

	isDeflated
		ifTrue:
		[
			data :=
			(
				ZLibReadStream
					on:	data
			) upToEnd asByteArray.
		].

	type := self element.
	width := type byteSize.

	^
	(
		0
			to:	count - 1
	) asArray
		collect:
		[ :each |
			type
				valueIn:	data
				at:	each * width.
		].
]

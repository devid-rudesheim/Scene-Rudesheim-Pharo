"
A value of a layer element that is not read. It keeps the string of the file and fails only when used.
"
Class {
	#name : 'UnsupportedSceneFbxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'text'
	],
	#category : 'Rudesheim-Scene-Fbx-LayerElement',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'LayerElement'
}

{ #category : 'instance creation' }
UnsupportedSceneFbxRudesheim class >> text: aString [
	^ self new
		setText:	aString;
		yourself.
]

{ #category : 'initialization' }
UnsupportedSceneFbxRudesheim >> setText: aString [
	text := aString.
]

{ #category : 'accessing' }
UnsupportedSceneFbxRudesheim >> defaultText [
	^ self
		error:	'text is not set'.
]

{ #category : 'accessing' }
UnsupportedSceneFbxRudesheim >> text [
	^ text
		ifNil:
		[
			text := self defaultText.
		].
]

{ #category : 'accessing' }
UnsupportedSceneFbxRudesheim >> Fbx [
	^ self.
]

{ #category : 'reading' }
UnsupportedSceneFbxRudesheim >> cornerNumbersIn: anElementNodeSceneFbxRudesheim
reference: aReferenceSceneRudesheim
indexKey: anIndexKeyString
count: aCornerCountInteger [
	^ self
		error:	'unsupported FBX value: ' , self text.
]

{ #category : 'reading' }
UnsupportedSceneFbxRudesheim >> polygonNumbers: aNumberArray
count: aPolygonCountInteger [
	^ self
		error:	'unsupported FBX value: ' , self text.
]

{ #category : 'reading' }
UnsupportedSceneFbxRudesheim >> numbersIn: anElementNodeSceneFbxRudesheim
at: anIndexKeyString
count: aCornerCountInteger [
	^ self
		error:	'unsupported FBX value: ' , self text.
]

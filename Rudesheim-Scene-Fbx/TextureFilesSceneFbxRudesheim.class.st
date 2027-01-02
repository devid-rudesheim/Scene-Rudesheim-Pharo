"
The picture files of a model: beside it or in a Textures folder.
"
Class {
	#name : 'TextureFilesSceneFbxRudesheim',
	#superclass : 'Object',
	#instVars : [
		'model'
	],
	#category : 'Rudesheim-Scene-Fbx-Reader',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Reader'
}

{ #category : 'instance creation' }
TextureFilesSceneFbxRudesheim class >> on: aModelFileReference [
	^ self new
		setModel:	aModelFileReference;
		yourself.
]

{ #category : 'initialization' }
TextureFilesSceneFbxRudesheim >> setModel: aModelFileReference [
	model := aModelFileReference.
]

{ #category : 'defaults' }
TextureFilesSceneFbxRudesheim >> defaultModel [
	^ self
		error:	'model is not set'.
]

{ #category : 'accessing' }
TextureFilesSceneFbxRudesheim >> model [
	^ model
		ifNil:
		[
			model := self defaultModel.
		].
]

{ #category : 'accessing' }
TextureFilesSceneFbxRudesheim >> allNamed: aString [
	|
		folder
	|

	folder := self model parent.

	^
	{
		( folder / aString ).
		( folder / 'Textures' / aString ).
		( folder parent / 'Textures' / aString )
	}
		select:
		[ :each |
			each isFile.
		].
]

{ #category : 'accessing' }
TextureFilesSceneFbxRudesheim >> fileNamed: aString [
	^
	(
		self
			allNamed:	aString
	)
		at:	1
		ifAbsent:
		[
			self
				error:	'no picture ' , aString , ' for ' , self model basename.
		].
]

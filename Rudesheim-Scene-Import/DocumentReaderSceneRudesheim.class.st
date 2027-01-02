"
A reader that opens a document and reads the source model out of it; every picture is read once. Subclasses answer open:, convention, parts and bones.
"
Class {
	#name : 'DocumentReaderSceneRudesheim',
	#superclass : 'ReaderSceneRudesheim',
	#instVars : [
		'textures'
	],
	#category : 'Rudesheim-Scene-Import-Build',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Build'
}

{ #category : 'defaults' }
DocumentReaderSceneRudesheim >> defaultTextures [
	^ Dictionary new.
]

{ #category : 'accessing' }
DocumentReaderSceneRudesheim >> textures [
	^ textures
		ifNil:
		[
			textures := self defaultTextures.
		].
]

{ #category : 'accessing' }
DocumentReaderSceneRudesheim >> bodies [
	"for formats without collision shapes"
	^ Rudesheim Scene BodiesPhysics
		count:	0.
]

{ #category : 'reading' }
DocumentReaderSceneRudesheim >> read: aSourceFileReference
entry: aSourceManifestEntrySceneRudesheim [
	self
		open:	aSourceFileReference.

	^ Rudesheim Scene SourceModel
		fromDocumentReader:	self.
]

{ #category : 'reading' }
DocumentReaderSceneRudesheim >> open: aSourceFileReference [
	self subclassResponsibility.
]

{ #category : 'accessing' }
DocumentReaderSceneRudesheim >> joints [
	"for formats without constraints"
	^ Rudesheim Scene JointsPhysics new.
]

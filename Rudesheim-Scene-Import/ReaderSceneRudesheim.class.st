"
Subclasses read one file format into a SourceModelSceneRudesheim.
"
Class {
	#name : 'ReaderSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'folder'
	],
	#category : 'Rudesheim-Scene-Import-Build',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Build'
}

{ #category : 'testing' }
ReaderSceneRudesheim class >> canRead: aFileReference [
	^ false.
]

{ #category : 'instance creation' }
ReaderSceneRudesheim class >> for: aFileReference [
	^
	(
		self allSubclasses
			detect:
			[ :each |
				each
					canRead:	aFileReference.
			]
			ifNone:
			[
				Error
					signal:	'no reader for ' , aFileReference basename.
			]
	) new.
]

{ #category : 'reading' }
ReaderSceneRudesheim >> read: aSourceFileReference
entry: aSourceManifestEntrySceneRudesheim [
	^ self subclassResponsibility.
]

{ #category : 'reading' }
ReaderSceneRudesheim >> readMotion: aSourceFileReference
entry: aSourceManifestMotionEntrySceneRudesheim [
	^ Error
		signal:	'no motion can be read from ' , aSourceFileReference basename.
]

{ #category : 'defaults' }
ReaderSceneRudesheim >> defaultFolder [
	^ self
		error:	'folder is not set'.
]

{ #category : 'accessing' }
ReaderSceneRudesheim >> folder [
	^ folder
		ifNil:
		[
			folder := self defaultFolder.
		].
]

{ #category : 'accessing' }
ReaderSceneRudesheim >> folder: aFileReference [
	folder := aFileReference.
]

{ #category : 'reading' }
ReaderSceneRudesheim >> readRig: aFileReference [
	^ Error
		signal:	'no rig can be read from ' , aFileReference basename.
]

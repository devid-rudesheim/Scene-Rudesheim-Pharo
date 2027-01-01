"
VMD motions. The manifest entry names the model the motion moves with modelPath, relative to the manifest.
"
Class {
	#name : 'ReaderSceneVmdRudesheim',
	#superclass : 'ReaderSceneRudesheim',
	#category : 'Rudesheim-Scene-Vmd-Reading',
	#package : 'Rudesheim-Scene-Vmd',
	#tag : 'Reading'
}

{ #category : 'testing' }
ReaderSceneVmdRudesheim class >> canRead: aFileReference [
	^ 'vmd' = aFileReference extension asLowercase.
]

{ #category : 'reading' }
ReaderSceneVmdRudesheim >> read: aSourceFileReference
entry: aSourceManifestEntrySceneRudesheim [
	^ Error
		signal:	'a VMD file holds no model: ' , aSourceFileReference basename.
]

{ #category : 'reading' }
ReaderSceneVmdRudesheim >> rigFor: aSourceManifestMotionEntrySceneRudesheim [
	|
		path
		file
	|

	path := aSourceManifestMotionEntrySceneRudesheim modelPath.

	path isEmpty
		ifTrue:
		[
			Error
				signal:	'a VMD motion needs modelPath in the manifest'.
		].

	file :=
		self folder
			resolveString:	path.

	^
	(
		Rudesheim Scene Reader
			for:	file
	)
		readRig:	file.
]

{ #category : 'reading' }
ReaderSceneVmdRudesheim >> readMotion: aSourceFileReference
entry: aSourceManifestMotionEntrySceneRudesheim [
	|
		document
		motion
		vmdClass
	|

	vmdClass := Rudesheim Scene Vmd.

	document :=
		vmdClass Document
			on:
			(
				aSourceFileReference
					binaryReadStreamDo:
					[ :stream |
						stream upToEnd.
					]
			).

	motion :=
		vmdClass SourceMotion
			on:	document
			rig:
			(
				self
					rigFor:	aSourceManifestMotionEntrySceneRudesheim
			).

	motion checkMovesTheRig.
	^ motion.
]

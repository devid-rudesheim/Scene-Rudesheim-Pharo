"
Where things start and how the ground lies: placements and named paths, in the units of the program that
uses it. It is written by hand in STON and kept in a catalog beside the models.
"
Class {
	#name : 'StageSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'placements',
		'paths'
	],
	#category : 'Rudesheim-Scene-Stage',
	#package : 'Rudesheim-Scene',
	#tag : 'Stage'
}

{ #category : 'defaults' }
StageSceneRudesheim >> defaultName [
	^ self
		error:	'name is not set'.
]

{ #category : 'accessing' }
StageSceneRudesheim >> name [
	^ name
		ifNil:
		[
			name := self defaultName.
		].
]

{ #category : 'accessing' }
StageSceneRudesheim >> name: aString [
	name := aString.
]

{ #category : 'defaults' }
StageSceneRudesheim >> defaultPlacements [
	^ #(  ).
]

{ #category : 'accessing' }
StageSceneRudesheim >> placements [
	^ placements
		ifNil:
		[
			placements := self defaultPlacements.
		].
]

{ #category : 'accessing' }
StageSceneRudesheim >> placements: aPlacementsArray [
	placements := aPlacementsArray.
]

{ #category : 'defaults' }
StageSceneRudesheim >> defaultPaths [
	^ #(  ).
]

{ #category : 'accessing' }
StageSceneRudesheim >> paths [
	^ paths
		ifNil:
		[
			paths := self defaultPaths.
		].
]

{ #category : 'accessing' }
StageSceneRudesheim >> paths: aPathsArray [
	paths := aPathsArray.
]

{ #category : 'reading' }
StageSceneRudesheim class >> read: aFileReference [
	^ aFileReference
		readStreamDo:
		[ :each |
			(
				STON reader
					on:	each
			) next.
		].
]

{ #category : 'accessing' }
StageSceneRudesheim >> placementsOfKind: aSymbol [
	^ self placements
		select:
		[ :each |
			each kind = aSymbol.
		].
]

{ #category : 'accessing' }
StageSceneRudesheim >> pathNamed: aString [
	^ self paths
		detect:
		[ :each |
			each name = aString.
		]
		ifNone:
		[
			self
				error:	'no path is named ' , aString.
		].
]

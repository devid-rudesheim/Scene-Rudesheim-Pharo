"
One source of the manifest (STON). path is relative to the manifest.
"
Class {
	#name : 'ManifestEntrySceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'path',
		'license',
		'appliedMorphNames'
	],
	#category : 'Rudesheim-Scene-Import-Build',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Build'
}

{ #category : 'defaults' }
ManifestEntrySceneRudesheim >> defaultName [
	^ self
		error:	'name is not set'.
]

{ #category : 'accessing' }
ManifestEntrySceneRudesheim >> name [
	^ name
		ifNil:
		[
			name := self defaultName.
		].
]

{ #category : 'accessing' }
ManifestEntrySceneRudesheim >> name: aString [
	name := aString.
]

{ #category : 'defaults' }
ManifestEntrySceneRudesheim >> defaultPath [
	^ self
		error:	'path is not set'.
]

{ #category : 'accessing' }
ManifestEntrySceneRudesheim >> path [
	^ path
		ifNil:
		[
			path := self defaultPath.
		].
]

{ #category : 'accessing' }
ManifestEntrySceneRudesheim >> path: aString [
	path := aString.
]

{ #category : 'defaults' }
ManifestEntrySceneRudesheim >> defaultLicense [
	^ self
		error:	'license is not set'.
]

{ #category : 'accessing' }
ManifestEntrySceneRudesheim >> license [
	^ license
		ifNil:
		[
			license := self defaultLicense.
		].
]

{ #category : 'accessing' }
ManifestEntrySceneRudesheim >> license: aString [
	license := aString.
]

{ #category : 'defaults' }
ManifestEntrySceneRudesheim >> defaultAppliedMorphNames [
	^ #(  ).
]

{ #category : 'accessing' }
ManifestEntrySceneRudesheim >> appliedMorphNames [
	^ appliedMorphNames
		ifNil:
		[
			appliedMorphNames := self defaultAppliedMorphNames.
		].
]

{ #category : 'accessing' }
ManifestEntrySceneRudesheim >> appliedMorphNames: anArray [
	appliedMorphNames := anArray.
]

{ #category : 'building' }
ManifestEntrySceneRudesheim >> addTo: aCatalogSceneRudesheim
from: aBuilderSceneRudesheim [
	aCatalogSceneRudesheim
		add:
		(
			aBuilderSceneRudesheim
				graphicsModelFor:	self
		).
]

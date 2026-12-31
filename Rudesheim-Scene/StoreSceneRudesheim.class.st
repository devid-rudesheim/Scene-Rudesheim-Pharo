"
Writes a catalog into a Soil database and reads it back.
"
Class {
	#name : 'StoreSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'path'
	],
	#category : 'Rudesheim-Scene-Store',
	#package : 'Rudesheim-Scene',
	#tag : 'Store'
}

{ #category : 'defaults' }
StoreSceneRudesheim >> defaultPath [
	^ self
		error:	'path is not set'.
]

{ #category : 'accessing' }
StoreSceneRudesheim >> path [
	^ path
		ifNil:
		[
			path := self defaultPath.
		].
]

{ #category : 'instance creation' }
StoreSceneRudesheim class >> onPath: aFileReference [
	^ self new
		setPath:	aFileReference;
		yourself.
]

{ #category : 'writing' }
StoreSceneRudesheim >> write: aCatalogSceneRudesheim [
	(
		Soil
			ensureOnPath:	self path
	) intoRHScope
		do:
		[ :aSoil |
			|
				transaction
			|

			transaction := aSoil newTransaction.

			transaction
				root:	aCatalogSceneRudesheim.

			aCatalogSceneRudesheim sharedObjects
				do:
				[ :each |
					transaction
						makeRoot:	each.
				].

			transaction commit.
		].
]

{ #category : 'reading' }
StoreSceneRudesheim >> readDo: aBlockClosure [
	^
	(
		Soil
			openOnPath:	self path
	) intoRHScope
		do:
		[ :aSoil |
			|
				transaction
			|

			transaction := aSoil newTransaction.
			[
				aBlockClosure
					value:	transaction root.
			]
				ensure:
				[
					transaction abort.
				].
		].
]

{ #category : 'initialization' }
StoreSceneRudesheim >> setPath: aFileReference [
	path := aFileReference.
]

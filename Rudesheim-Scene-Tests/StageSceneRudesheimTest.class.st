Class {
	#name : 'StageSceneRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Scene-Tests',
	#package : 'Rudesheim-Scene-Tests'
}

{ #category : 'private' }
StageSceneRudesheimTest >> stage [
	"a stage written as a person would, read back from its file"
	|
		file
	|

	file := FileLocator temp asFileReference / ( 'scene-stage-test-' , UUID new asString36 ).

	file
		writeStreamDo:
		[ :stream |
			stream
				nextPutAll:	'StageSceneRudesheim {
	#name : ''beach'',
	#placements : [
		PlacementSceneRudesheim { #kind : #start, #position : [ 0, 0, 16 ], #yaw : 180 },
		PlacementSceneRudesheim { #kind : #hill, #position : [ 360, 0, -135 ], #properties : { #radius : 95 } }
	],
	#paths : [
		PathSceneRudesheim { #name : ''course'', #points : [ [ 156, -120 ], [ 576, -150 ] ] }
	]
}'.
		].

	^
	[
		Rudesheim Scene Stage
			read:	file.
	]
		ensure:
		[
			file ensureDelete.
		].
]

{ #category : 'tests' }
StageSceneRudesheimTest >> testReadsPlacementsAndPaths [
	|
		stage
		hill
	|

	stage := self stage.

	hill :=
	(
		stage
			placementsOfKind:	#hill
	) first.

	self
		assert:	stage name
		equals:	'beach'.

	self
		assert:	hill position
		equals:	#( 360 0 -135 ).

	self
		assert:	hill yaw
		equals:	0.

	self
		assert:
		(
			hill
				propertyNamed:	#radius
		)
		equals:	95.

	self
		assert:
		(
			stage
				pathNamed:	'course'
		) points size
		equals:	2.

	self
		should:
		[
			stage
				pathNamed:	'canal'.
		]
		raise:	Error.
]

{ #category : 'tests' }
StageSceneRudesheimTest >> testStoredStageIsReadBack [
	|
		catalog
		directory
		sceneNamespace
		stage
		store
	|

	sceneNamespace := Rudesheim Scene.
	catalog := sceneNamespace Catalog new.
	stage := self stage.

	catalog
		addStage:	stage.

	self
		should:
		[
			catalog
				addStage:	stage.
		]
		raise:	Error.

	directory := FileLocator temp asFileReference / ( 'scene-stage-test-' , UUID new asString36 ).

	store :=
		sceneNamespace Store
			onPath:	directory.
	[
		store
			write:	catalog.

		store
			readDo:
			[ :stored |
				self
					assert:	stored stageNames
					equals:	#( 'beach' ).

				self
					assert:
					(
						(
							stored
								stageNamed:	'beach'
						)
							placementsOfKind:	#start
					) first yaw
					equals:	180.
			].
	]
		ensure:
		[
			directory ensureDeleteAll.
		].
]

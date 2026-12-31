"
Moves the nodes of a glTF file with the channels of one animation.
"
Class {
	#name : 'SourceMotionSceneGltfRudesheim',
	#superclass : 'SourceMotionSceneRudesheim',
	#instVars : [
		'reader',
		'channels'
	],
	#category : 'Rudesheim-SceneGltf-Animation',
	#package : 'Rudesheim-SceneGltf',
	#tag : 'Animation'
}

{ #category : 'defaults' }
SourceMotionSceneGltfRudesheim >> defaultReader [
	^ self
		error:	'reader is not set'.
]

{ #category : 'accessing' }
SourceMotionSceneGltfRudesheim >> reader [
	^ reader
		ifNil:
		[
			reader := self defaultReader.
		].
]

{ #category : 'accessing' }
SourceMotionSceneGltfRudesheim >> reader: aReaderSceneGltfRudesheim [
	reader := aReaderSceneGltfRudesheim.
]

{ #category : 'defaults' }
SourceMotionSceneGltfRudesheim >> defaultChannels [
	^ #(  ).
]

{ #category : 'accessing' }
SourceMotionSceneGltfRudesheim >> channels [
	^ channels
		ifNil:
		[
			channels := self defaultChannels.
		].
]

{ #category : 'accessing' }
SourceMotionSceneGltfRudesheim >> channels: anArray [
	channels := anArray.
]

{ #category : 'accessing' }
SourceMotionSceneGltfRudesheim >> startTime [
	^
	(
		self channels
			collect:
			[ :each |
				each times first.
			]
	) min.
]

{ #category : 'accessing' }
SourceMotionSceneGltfRudesheim >> endTime [
	^
	(
		self channels
			collect:
			[ :each |
				each times last.
			]
	) max.
]

{ #category : 'sampling' }
SourceMotionSceneGltfRudesheim >> nodesAt: aSecondsNumber [
	"copies of the nodes with the animated properties written into them"
	|
		nodes
	|

	nodes :=
		self reader nodes asArray
			collect:
			[ :each |
				each copy.
			].

	self channels
		do:
		[ :each |
			(
				nodes
					at:	each node + 1
			)
				at:	each path key
				put:
				(
					each
						valueAt:	aSecondsNumber
				).
		].

	^ nodes.
]

{ #category : 'testing' }
SourceMotionSceneGltfRudesheim >> checkMovesOnlySkeleton [
	"the motion of a node that no joint hangs from cannot be stored"
	|
		moving
		pending
		weightsPathGltfClass
	|

	weightsPathGltfClass := Rudesheim Scene Gltf WeightsPath.
	moving := Set new.

	pending :=
		OrderedCollection
			withAll:
			(
				(
					self reader document
						list:	'skins'
				)
					flatCollect:
					[ :each |
						each
							at:	'joints'.
					]
			).
	[
		pending isEmpty.
	]
		whileFalse:
		[
			|
				node
			|

			node := pending removeFirst.

			(
				moving
					includes:	node
			)
				ifFalse:
				[
					moving
						add:	node.

					pending
						addAll:
						(
							self reader
								parentOfNode:	node
						).
				].
		].

	self channels
		do:
		[ :each |
			each path = weightsPathGltfClass
				ifFalse:
				[
					(
						moving
							includes:	each node
					)
						ifFalse:
						[
							Error
								signal:	'an animation moves a node outside the skeleton: ' , each node printString.
						].
				].
		].
]

{ #category : 'sampling' }
SourceMotionSceneGltfRudesheim >> boneTransformsAt: aSecondsNumber [
	|
		globals
	|

	self bones isEmpty
		ifTrue:
		[
			^ #(  ).
		].

	globals :=
		self reader
			globalsOfNodes:
			(
				self
					nodesAt:	aSecondsNumber
			).

	^
	(
		self reader skin
			at:	'joints'
	) asArray
		collect:
		[ :each |
			globals
				at:	each.
		].
]

{ #category : 'sampling' }
SourceMotionSceneGltfRudesheim >> morphWeightsAt: aSecondsNumber [
	|
		weights
		names
		weightsPathGltfClass
	|

	weightsPathGltfClass := Rudesheim Scene Gltf WeightsPath.

	weights :=
	(
		self channels
			select:
			[ :each |
				each path = weightsPathGltfClass.
			]
	) asArray
		flatCollect:
		[ :channel |
			|
				node
				mesh
			|

			node :=
				self reader nodes
					at:	channel node + 1.

			mesh :=
			(
				self reader document
					list:	'meshes'
			)
				at:
				(
					node
						at:	'mesh'
				) + 1.

			(
				self reader
					morphNamesOf:	mesh
			) asArray
				with:
				(
					channel
						valueAt:	aSecondsNumber
				) asArray
				collect:
				[ :name :weight |
					name -> weight.
				].
		].

	names :=
		weights
			collect:
			[ :each |
				each key.
			].

	names
		detect:
		[ :each |
			1 <
			(
				names
					occurrencesOf:	each
			).
		]
		ifFound:
		[ :each |
			Error
				signal:	'two meshes animate a morph named ' , each.
		].

	^ weights asDictionary.
]

{ #category : 'instance creation' }
SourceMotionSceneGltfRudesheim class >> fromReader: aReaderSceneGltfRudesheim
animation: anAnimationDictionary [
	^ self new
		initializeFromReader:	aReaderSceneGltfRudesheim
		animation:	anAnimationDictionary;
		yourself.
]

{ #category : 'initialization' }
SourceMotionSceneGltfRudesheim >> initializeFromReader: aReaderSceneGltfRudesheim
animation: anAnimationDictionary [
	self
		convention:	aReaderSceneGltfRudesheim convention;
		bones:	aReaderSceneGltfRudesheim bones;
		reader:	aReaderSceneGltfRudesheim;
		channels:
		(
			Rudesheim Scene Gltf Channel
				allOf:	anAnimationDictionary
				in:	aReaderSceneGltfRudesheim document
		).
]

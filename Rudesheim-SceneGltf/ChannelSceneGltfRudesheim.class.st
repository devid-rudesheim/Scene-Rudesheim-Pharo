"
The keys of one animated property of one node.
"
Class {
	#name : 'ChannelSceneGltfRudesheim',
	#superclass : 'Object',
	#instVars : [
		'node',
		'path',
		'times',
		'values',
		'isStep'
	],
	#category : 'Rudesheim-SceneGltf-Animation',
	#package : 'Rudesheim-SceneGltf',
	#tag : 'Animation'
}

{ #category : 'defaults' }
ChannelSceneGltfRudesheim >> defaultNode [
	^ self
		error:	'node is not set'.
]

{ #category : 'accessing' }
ChannelSceneGltfRudesheim >> node [
	^ node
		ifNil:
		[
			node := self defaultNode.
		].
]

{ #category : 'accessing' }
ChannelSceneGltfRudesheim >> node: anInteger [
	node := anInteger.
]

{ #category : 'defaults' }
ChannelSceneGltfRudesheim >> defaultPath [
	^ self
		error:	'path is not set'.
]

{ #category : 'accessing' }
ChannelSceneGltfRudesheim >> path [
	^ path
		ifNil:
		[
			path := self defaultPath.
		].
]

{ #category : 'accessing' }
ChannelSceneGltfRudesheim >> path: aPathClass [
	path := aPathClass.
]

{ #category : 'defaults' }
ChannelSceneGltfRudesheim >> defaultTimes [
	^ self
		error:	'times is not set'.
]

{ #category : 'accessing' }
ChannelSceneGltfRudesheim >> times [
	^ times
		ifNil:
		[
			times := self defaultTimes.
		].
]

{ #category : 'accessing' }
ChannelSceneGltfRudesheim >> times: anArray [
	times := anArray.
]

{ #category : 'defaults' }
ChannelSceneGltfRudesheim >> defaultValues [
	^ self
		error:	'values is not set'.
]

{ #category : 'accessing' }
ChannelSceneGltfRudesheim >> values [
	^ values
		ifNil:
		[
			values := self defaultValues.
		].
]

{ #category : 'accessing' }
ChannelSceneGltfRudesheim >> values: anArray [
	values := anArray.
]

{ #category : 'defaults' }
ChannelSceneGltfRudesheim >> defaultIsStep [
	^ false.
]

{ #category : 'accessing' }
ChannelSceneGltfRudesheim >> isStep [
	^ isStep
		ifNil:
		[
			isStep := self defaultIsStep.
		].
]

{ #category : 'accessing' }
ChannelSceneGltfRudesheim >> isStep: aBoolean [
	isStep := aBoolean.
]

{ #category : 'instance creation' }
ChannelSceneGltfRudesheim class >> allOf: anAnimationDictionary
in: aDocumentSceneGltfRudesheim [
	^
	(
		anAnimationDictionary
			at:	'channels'
	) asArray
		collect:
		[ :each |
			self
				of:	each
				sampler:
				(
					(
						anAnimationDictionary
							at:	'samplers'
					)
						at:
						(
							each
								at:	'sampler'
						) + 1
				)
				in:	aDocumentSceneGltfRudesheim.
		].
]

{ #category : 'instance creation' }
ChannelSceneGltfRudesheim class >> of: aChannelDictionary
sampler: aSamplerDictionary
in: aDocumentSceneGltfRudesheim [
	|
		interpolation
		times
		values
		width
		target
	|

	interpolation :=
		aSamplerDictionary
			at:	'interpolation'
			ifAbsent:
			[
				'LINEAR'.
			].

	(
		#( 'LINEAR' 'STEP' )
			includes:	interpolation
	)
		ifFalse:
		[
			Error
				signal:	'unsupported interpolation: ' , interpolation.
		].

	times :=
		aDocumentSceneGltfRudesheim
			valuesOfAccessor:
			(
				aSamplerDictionary
					at:	'input'
			).

	values :=
		aDocumentSceneGltfRudesheim
			valuesOfAccessor:
			(
				aSamplerDictionary
					at:	'output'
			).

	width := values size // times size.

	target :=
		aChannelDictionary
			at:	'target'.

	^ self new
		node:
		(
			target
				at:	'node'
		);
		path:
		(
			Rudesheim Scene Gltf ChannelPath
				forKey:
				(
					target
						at:	'path'
				)
		);
		times:	times;
		values:
		(
			(
				1
					to:	times size
			) asArray
				collect:
				[ :each |
					(
						values
							copyFrom:	( each - 1 ) * width + 1
							to:	each * width
					) asArray.
				]
		);
		isStep:	interpolation = 'STEP';
		yourself.
]

{ #category : 'sampling' }
ChannelSceneGltfRudesheim >> valueAt: aSecondsNumber [
	|
		next
		from
		fraction
	|

	next :=
		self times
			findFirst:
			[ :each |
				aSecondsNumber < each.
			].

	0 = next
		ifTrue:
		[
			^ self values last.
		].

	1 = next
		ifTrue:
		[
			^ self values first.
		].

	from :=
		self values
			at:	next - 1.

	self isStep
		ifTrue:
		[
			^ from.
		].

	fraction :=
		aSecondsNumber -
		(
			self times
				at:	next - 1
		) /
		(
			(
				self times
					at:	next
			) -
			(
				self times
					at:	next - 1
			)
		).

	^ self path
		interpolate:	from
		to:
		(
			self values
				at:	next
		)
		by:	fraction.
]

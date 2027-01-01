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
	#category : 'Rudesheim-Scene-Gltf-Animation',
	#package : 'Rudesheim-Scene-Gltf',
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
	^ self new
		setFromChannel:	aChannelDictionary
		sampler:	aSamplerDictionary
		in:	aDocumentSceneGltfRudesheim;
		yourself.
]

{ #category : 'sampling' }
ChannelSceneGltfRudesheim >> valueAt: aSecondsNumber [
	|
		next
		previous
		start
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

	previous := next - 1.

	from :=
		self values
			at:	previous.

	self isStep
		ifTrue:
		[
			^ from.
		].

	start :=
		self times
			at:	previous.

	fraction :=
		aSecondsNumber - start /
		(
			(
				self times
					at:	next
			) - start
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

{ #category : 'initialization' }
ChannelSceneGltfRudesheim >> setFromChannel: aChannelDictionary
sampler: aSamplerDictionary
in: aDocumentSceneGltfRudesheim [
	|
		interpolation
		outputs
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

	outputs :=
		aDocumentSceneGltfRudesheim
			valuesOfAccessor:
			(
				aSamplerDictionary
					at:	'output'
			).

	width := outputs size // times size.

	target :=
		aChannelDictionary
			at:	'target'.

	node :=
		target
			at:	'node'.

	path :=
		Rudesheim Scene Gltf ChannelPath
			forKey:
			(
				target
					at:	'path'
			).

	values :=
	(
		1
			to:	times size
	) asArray
		collect:
		[ :each |
			(
				outputs
					copyFrom:	( each - 1 ) * width + 1
					to:	each * width
			) asArray.
		].

	isStep := interpolation = 'STEP'.
]

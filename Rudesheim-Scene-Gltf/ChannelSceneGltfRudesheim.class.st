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
		'interpolation'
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
ChannelSceneGltfRudesheim >> defaultInterpolation [
	^ Rudesheim Scene Gltf LinearInterpolation.
]

{ #category : 'accessing' }
ChannelSceneGltfRudesheim >> interpolation [
	^ interpolation
		ifNil:
		[
			interpolation := self defaultInterpolation.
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
		duration
		keyTimes
		keyValues
	|

	keyTimes := self times.
	keyValues := self values.

	next :=
		keyTimes
			findFirst:
			[ :each |
				aSecondsNumber < each.
			].

	0 = next
		ifTrue:
		[
			^ self interpolation
				valueOfKey:	keyValues last.
		].

	1 = next
		ifTrue:
		[
			^ self interpolation
				valueOfKey:	keyValues first.
		].

	previous := next - 1.

	start :=
		keyTimes
			at:	previous.

	duration :=
	(
		keyTimes
			at:	next
	) - start.

	^ self interpolation
		from:
		(
			keyValues
				at:	previous
		)
		to:
		(
			keyValues
				at:	next
		)
		by:	( aSecondsNumber - start ) / duration
		over:	duration
		path:	self path.
]

{ #category : 'initialization' }
ChannelSceneGltfRudesheim >> setFromChannel: aChannelDictionary
sampler: aSamplerDictionary
in: aDocumentSceneGltfRudesheim [
	|
		outputs
		width
		target
		gltfClass
	|

	gltfClass := Rudesheim Scene Gltf.

	interpolation :=
		gltfClass Interpolation
			forKey:
			(
				aSamplerDictionary
					at:	'interpolation'
					ifAbsent:
					[
						gltfClass LinearInterpolation key.
					]
			).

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
		gltfClass ChannelPath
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
]

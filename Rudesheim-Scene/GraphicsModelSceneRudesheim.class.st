"
The geometry of one skeleton. skeleton answers a SkeletonSceneRudesheim without bones when unskinned.
"
Class {
	#name : 'GraphicsModelSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'source',
		'license',
		'contentHash',
		'vertices',
		'indices',
		'materials',
		'morphs',
		'skeleton',
		'bodies',
		'joints'
	],
	#category : 'Rudesheim-Scene-Assets',
	#package : 'Rudesheim-Scene',
	#tag : 'Assets'
}

{ #category : 'defaults' }
GraphicsModelSceneRudesheim >> defaultName [
	^ ''.
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> name [
	^ name
		ifNil:
		[
			name := self defaultName.
		].
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> name: aString [
	name := aString.
]

{ #category : 'defaults' }
GraphicsModelSceneRudesheim >> defaultSource [
	^ ''.
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> source [
	^ source
		ifNil:
		[
			source := self defaultSource.
		].
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> source: aString [
	source := aString.
]

{ #category : 'defaults' }
GraphicsModelSceneRudesheim >> defaultLicense [
	^ ''.
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> license [
	^ license
		ifNil:
		[
			license := self defaultLicense.
		].
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> license: aString [
	license := aString.
]

{ #category : 'defaults' }
GraphicsModelSceneRudesheim >> defaultContentHash [
	^ ''.
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> contentHash [
	^ contentHash
		ifNil:
		[
			contentHash := self defaultContentHash.
		].
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> contentHash: aString [
	contentHash := aString.
]

{ #category : 'defaults' }
GraphicsModelSceneRudesheim >> defaultVertices [
	^ Rudesheim Scene Vertices new.
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> vertices [
	^ vertices
		ifNil:
		[
			vertices := self defaultVertices.
		].
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> vertices: aVerticesSceneRudesheim [
	vertices := aVerticesSceneRudesheim.
]

{ #category : 'defaults' }
GraphicsModelSceneRudesheim >> defaultIndices [
	^ ByteArray new.
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> indices [
	^ indices
		ifNil:
		[
			indices := self defaultIndices.
		].
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> indices: aByteArray [
	indices := aByteArray.
]

{ #category : 'defaults' }
GraphicsModelSceneRudesheim >> defaultMaterials [
	^ #(  ).
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> materials [
	^ materials
		ifNil:
		[
			materials := self defaultMaterials.
		].
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> materials: anArray [
	materials := anArray.
]

{ #category : 'defaults' }
GraphicsModelSceneRudesheim >> defaultMorphs [
	^ Dictionary new.
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> morphs [
	^ morphs
		ifNil:
		[
			morphs := self defaultMorphs.
		].
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> morphs: aDictionary [
	morphs := aDictionary.
]

{ #category : 'defaults' }
GraphicsModelSceneRudesheim >> defaultSkeleton [
	^ Rudesheim Scene Skeleton new.
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> skeleton [
	^ skeleton
		ifNil:
		[
			skeleton := self defaultSkeleton.
		].
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> skeleton: aSkeletonSceneRudesheim [
	skeleton := aSkeletonSceneRudesheim.
]

{ #category : 'defaults' }
GraphicsModelSceneRudesheim >> defaultBodies [
	^ Rudesheim Scene BodiesPhysics new.
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> bodies [
	^ bodies
		ifNil:
		[
			bodies := self defaultBodies.
		].
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> bodies: aBodiesPhysicsSceneRudesheim [
	bodies := aBodiesPhysicsSceneRudesheim.
]

{ #category : 'defaults' }
GraphicsModelSceneRudesheim >> defaultJoints [
	^ Rudesheim Scene JointsPhysics new.
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> joints [
	^ joints
		ifNil:
		[
			joints := self defaultJoints.
		].
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> joints: aJointsPhysicsSceneRudesheim [
	joints := aJointsPhysicsSceneRudesheim.
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> textures [
	|
		textures
	|

	"yourself: references loaded from Soil can be distinct proxies of one texture"
	textures := IdentitySet new.

	self materials
		do:
		[ :each |
			each baseTextures , each sphereTextures , each toonTextures
				do:
				[ :texture |
					textures
						add:	texture yourself.
				].
		].

	^ textures asArray.
]

{ #category : 'accessing' }
GraphicsModelSceneRudesheim >> sharedObjects [
	^ self textures ,
	{
		self skeleton.
		self bodies.
		self joints.
		self
	}.
]

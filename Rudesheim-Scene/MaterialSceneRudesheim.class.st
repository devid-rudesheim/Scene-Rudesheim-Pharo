"
An index range with its colours. Each texture accessor answers an empty or a one element Array.

baseTextures and emissiveTextures are sRGB; normalTextures (OpenGL style: green points up in the picture) and ormTextures (red: ambient occlusion, green: roughness, blue: metallic) hold linear numbers. emissive is sRGB and emissiveStrength multiplies it in linear light. metallic and roughness multiply the ormTextures picture when there is one. isMasked: texels with little alpha are cut out. isBlended: drawn translucent.
"
Class {
	#name : 'MaterialSceneRudesheim',
	#superclass : 'Object',
	#instVars : [
		'name',
		'indexStart',
		'indexCount',
		'diffuse',
		'ambient',
		'edgeColor',
		'edgeWidth',
		'isEdged',
		'isDoubleSided',
		'baseTextures',
		'sphereTextures',
		'toonTextures',
		'sphereMode',
		'normalTextures',
		'emissiveTextures',
		'ormTextures',
		'emissive',
		'emissiveStrength',
		'metallic',
		'roughness',
		'isMasked',
		'isBlended'
	],
	#category : 'Rudesheim-Scene-Assets',
	#package : 'Rudesheim-Scene',
	#tag : 'Assets'
}

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultName [
	^ ''.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> name [
	^ name
		ifNil:
		[
			name := self defaultName.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultIndexStart [
	^ 0.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> indexStart [
	^ indexStart
		ifNil:
		[
			indexStart := self defaultIndexStart.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultIndexCount [
	^ 0.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> indexCount [
	^ indexCount
		ifNil:
		[
			indexCount := self defaultIndexCount.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> indexCount: anInteger [
	indexCount := anInteger.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultDiffuse [
	^ #( 1 1 1 1 ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> diffuse [
	^ diffuse
		ifNil:
		[
			diffuse := self defaultDiffuse.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultAmbient [
	^ #( 0 0 0 ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> ambient [
	^ ambient
		ifNil:
		[
			ambient := self defaultAmbient.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultEdgeColor [
	^ #( 0 0 0 1 ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> edgeColor [
	^ edgeColor
		ifNil:
		[
			edgeColor := self defaultEdgeColor.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultEdgeWidth [
	^ 0.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> edgeWidth [
	^ edgeWidth
		ifNil:
		[
			edgeWidth := self defaultEdgeWidth.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultIsEdged [
	^ false.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> isEdged [
	^ isEdged
		ifNil:
		[
			isEdged := self defaultIsEdged.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultIsDoubleSided [
	^ false.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> isDoubleSided [
	^ isDoubleSided
		ifNil:
		[
			isDoubleSided := self defaultIsDoubleSided.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultBaseTextures [
	^ #(  ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> baseTextures [
	^ baseTextures
		ifNil:
		[
			baseTextures := self defaultBaseTextures.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> baseTextures: anArray [
	baseTextures := anArray.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultSphereTextures [
	^ #(  ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> sphereTextures [
	^ sphereTextures
		ifNil:
		[
			sphereTextures := self defaultSphereTextures.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> sphereTextures: anArray [
	sphereTextures := anArray.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultToonTextures [
	^ #(  ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> toonTextures [
	^ toonTextures
		ifNil:
		[
			toonTextures := self defaultToonTextures.
		].
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> toonTextures: anArray [
	toonTextures := anArray.
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultSphereMode [
	^ 0.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> sphereMode [
	^ sphereMode
		ifNil:
		[
			sphereMode := self defaultSphereMode.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultNormalTextures [
	^ #(  ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> normalTextures [
	^ normalTextures
		ifNil:
		[
			normalTextures := self defaultNormalTextures.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultEmissiveTextures [
	^ #(  ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> emissiveTextures [
	^ emissiveTextures
		ifNil:
		[
			emissiveTextures := self defaultEmissiveTextures.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultOrmTextures [
	^ #(  ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> ormTextures [
	^ ormTextures
		ifNil:
		[
			ormTextures := self defaultOrmTextures.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultEmissive [
	^ #( 0 0 0 ).
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> emissive [
	^ emissive
		ifNil:
		[
			emissive := self defaultEmissive.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultEmissiveStrength [
	^ 0.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> emissiveStrength [
	^ emissiveStrength
		ifNil:
		[
			emissiveStrength := self defaultEmissiveStrength.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultMetallic [
	^ 0.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> metallic [
	^ metallic
		ifNil:
		[
			metallic := self defaultMetallic.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultRoughness [
	^ 1.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> roughness [
	^ roughness
		ifNil:
		[
			roughness := self defaultRoughness.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultIsMasked [
	^ false.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> isMasked [
	^ isMasked
		ifNil:
		[
			isMasked := self defaultIsMasked.
		].
]

{ #category : 'defaults' }
MaterialSceneRudesheim >> defaultIsBlended [
	^ false.
]

{ #category : 'accessing' }
MaterialSceneRudesheim >> isBlended [
	^ isBlended
		ifNil:
		[
			isBlended := self defaultIsBlended.
		].
]

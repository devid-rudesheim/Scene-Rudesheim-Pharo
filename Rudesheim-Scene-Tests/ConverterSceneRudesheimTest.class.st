Class {
	#name : 'ConverterSceneRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Scene-Tests-Convert',
	#package : 'Rudesheim-Scene-Tests',
	#tag : 'Convert'
}

{ #category : 'fixtures' }
ConverterSceneRudesheimTest >> triangleModel [
	|
		part
	|

	part := SourcePartSceneRudesheim new
		positions: (BytesSceneRudesheim bytesOfFloats: #( 0 0 1 1 0 1 0 1 1 ));
		normals: (BytesSceneRudesheim bytesOfFloats: #( 0 0 1 0 0 1 0 0 1 ));
		textureCoordinates: (ByteArray new: 24);
		indices: (BytesSceneRudesheim bytesOfIntegers: #( 0 1 2 ));
		materials: { MaterialSceneRudesheim new indexCount: 3; yourself };
		yourself.

	^ SourceModelSceneRudesheim new
		name: 'triangle';
		convention: (ConventionSceneRudesheim new unit: 0.5; basis: (AffineSceneRudesheim scaleX: 1 y: 1 z: -1); yourself);
		parts: { part };
		yourself.
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testMirroredBasisMovesPointsAndSwapsWinding [
	|
		converted
	|

	converted := ConverterSceneRudesheim convert: self triangleModel.
	self
		assert:	(BytesSceneRudesheim floats: converted vertices positions at: 1 size: 3)
		equals:	#( 0.5 0.0 -0.5 ).
	self
		assert:	((0 to: 2) collect: [ :each | converted indices unsignedLongAt: each * 4 + 1 ]) asArray
		equals:	#( 0 2 1 ).
	self assert: (ValidatorSceneRudesheim reversedFaceRatio: converted) equals: 0.
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testWrongWindingIsRejected [
	|
		model
	|

	model := self triangleModel.
	model convention isFrontClockwise: true.
	self should: [ ValidatorSceneRudesheim validate: (ConverterSceneRudesheim convert: model) ] raise: Error.
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testIndexOutOfRangeIsRejected [
	|
		model
	|

	model := self triangleModel.
	model parts first indices: (BytesSceneRudesheim bytesOfIntegers: #( 0 1 3 )).
	self should: [ ValidatorSceneRudesheim validate: (ConverterSceneRudesheim convert: model) ] raise: Error.
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testAxisChangeOfQuaternionMatchesMatrices [
	|
		rotation
		basis
		expected
		actual
	|

	rotation := QuaternionSceneRudesheim normalized: #( 0.3 -0.5 0.2 0.7 ).
	basis := AffineSceneRudesheim rows: #( 1 0 0 0 0 0 1 0 0 -1 0 0 ).
	expected := (basis composedWith: (rotation asAffineWithTranslation: #( 0 0 0 ))) composedWith: basis inverse.
	actual := (rotation changedBy: basis) asAffineWithTranslation: #( 0 0 0 ).
	actual rows with: expected rows do: [ :found :wanted | self assert: (found - wanted) abs < 1.0e-9 ].
	(QuaternionSceneRudesheim rotationOf: actual) asArray
		with:	(rotation changedBy: basis) asArray
		do:	[ :found :wanted | self assert: (found - wanted) abs < 1.0e-9 ].
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testStoreKeepsSharedTexture [
	|
		catalog
		texture
		directory
	|

	texture := TextureSceneRudesheim new extent: 1 @ 1; pixels: #[ 1 2 3 4 ]; yourself.
	catalog := CatalogSceneRudesheim new.
	#( 'first' 'second' ) do:
	[ :name |
		|
			model
		|

		model := self triangleModel.
		model name: name.
		model parts first materials first baseTextures: { texture copy }.
		catalog add: (ConverterSceneRudesheim convert: model).
	].
	directory := FileLocator temp asFileReference / ('scene-store-test-' , UUID new asString36).
	[
		(StoreSceneRudesheim onPath: directory) write: catalog.
		(StoreSceneRudesheim onPath: directory) readDo:
		[ :stored |
			self
				assert:	(stored graphicsModelNamed: 'first') materials first baseTextures first yourself
				identicalTo:	(stored graphicsModelNamed: 'second') materials first baseTextures first yourself.
			self assert: (stored graphicsModelNamed: 'first') textures size equals: 1.
		].
	] ensure: [ directory ensureDeleteAll ].
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testEachAttributeWritesAndReadsItsOwnSlot [
	|
		part
		vertices
	|

	part := SourcePartSceneRudesheim new.
	vertices := VerticesSceneRudesheim new.
	Rudesheim Scene Attribute all doWithIndex:
	[ :each :index |
		each SourcePart write: (ByteArray new: 12 withAll: index) to: part.
		each Vertices write: (ByteArray new: 12 withAll: index) to: vertices.
	].
	Rudesheim Scene Attribute all doWithIndex:
	[ :each :index |
		self assert: (each SourcePart read: part) equals: (ByteArray new: 12 withAll: index).
		self assert: (each Vertices read: vertices) equals: (ByteArray new: 12 withAll: index).
	].
]

{ #category : 'tests' }
ConverterSceneRudesheimTest >> testMissingTextureCoordinatesBecomeZeros [
	|
		part
	|

	part := SourcePartSceneRudesheim new positions: (ByteArray new: 36); yourself.
	Rudesheim Scene Attribute TextureCoordinate SourcePart write: ByteArray new to: part.
	self assert: part textureCoordinates equals: (ByteArray new: 24).
]

"
PMX 2.0 through the viewer's MikuSurfPmxReader. That reader mirrors the depth itself, so the mirroring is undone here to hand the converter file coordinates.
"
Class {
	#name : 'ReaderScenePmxRudesheim',
	#superclass : 'ReaderSceneRudesheim',
	#category : 'Rudesheim-ScenePmx-Reading',
	#package : 'Rudesheim-ScenePmx',
	#tag : 'Reading'
}

{ #category : 'testing' }
ReaderScenePmxRudesheim class >> canRead: aFileReference [
	^ 'pmx' = aFileReference extension asLowercase.
]

{ #category : 'converting' }
ReaderScenePmxRudesheim >> partOf: aSourceMikuSurfModel
textures: aTextureArray [
	^ self class
		partOf:	aSourceMikuSurfModel
		textures:	aTextureArray.
]

{ #category : 'converting' }
ReaderScenePmxRudesheim class >> partOf: aSourceMikuSurfModel
textures: aTextureArray [
	|
		part
		materialClass
		morphClass
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.
	materialClass := sceneNamespace Material.
	morphClass := sceneNamespace Morph.
	part := sceneNamespace SourcePart new.

	Rudesheim Scene Attribute all
		do:
		[ :each |
			each SourcePart
				write:
				(
					each PMX
						read:	aSourceMikuSurfModel
				)
				to:	part.
		].

	^ part
		indices:	aSourceMikuSurfModel indexData;
		materials:
		(
			aSourceMikuSurfModel materials asArray
				collect:
				[ :each |
					materialClass
						fromPmxMaterial:	each
						textures:	aTextureArray.
				]
		);
		morphs:
		(
			aSourceMikuSurfModel morphs asArray
				collect:
				[ :each |
					morphClass
						fromPmxMorph:	each.
				]
		);
		yourself.
]

{ #category : 'converting' }
ReaderScenePmxRudesheim >> bonesOf: aMikuSurfModel [
	^ self class
		bonesOf:	aMikuSurfModel.
]

{ #category : 'converting' }
ReaderScenePmxRudesheim class >> bonesOf: aMikuSurfModel [
	|
		affineClass
		sceneNamespace
		sourceBoneClass
	|

	sceneNamespace := Rudesheim Scene.
	affineClass := sceneNamespace Affine.
	sourceBoneClass := sceneNamespace SourceBone.

	^ aMikuSurfModel bones asArray
		collect:
		[ :each |
			sourceBoneClass new
				name:	each name;
				parent:	each parent;
				rest:
				(
					affineClass
						rows:
						{
							1.
							0.
							0.
							each head first.
							0.
							1.
							0.
							each head second.
							0.
							0.
							1.
							each head third negated
						}
				);
				yourself.
		].
]

{ #category : 'reading' }
ReaderScenePmxRudesheim >> read: aSourceFileReference
entry: aSourceManifestEntrySceneRudesheim [
	|
		pmxReader
		pmxModel
		textures
		sourceModel
		pmxClass
		sceneNamespace
		textureClass
	|

	sceneNamespace := Rudesheim Scene.
	pmxClass := sceneNamespace PMX.
	textureClass := sceneNamespace Texture.

	pmxReader :=
		pmxClass File
			onFile:	aSourceFileReference.

	pmxModel :=
		pmxReader
			appliedMaterialMorphNames:	aSourceManifestEntrySceneRudesheim appliedMorphNames;
			read.

	textures :=
		pmxModel textures asArray
			collect:
			[ :each |
				textureClass
					fromPmxTexture:	each.
			].

	sourceModel :=
		sceneNamespace SourceModel
			fromPmxReader:	self
			model:	pmxModel
			textures:	textures
			file:	pmxReader.

	(
		pmxClass PhysicsReader
			on:	pmxReader
	)
		readInto:	sourceModel.

	^ sourceModel.
]

{ #category : 'reading' }
ReaderScenePmxRudesheim >> convention [
	^ self class convention.
]

{ #category : 'reading' }
ReaderScenePmxRudesheim class >> convention [
	|
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	^ sceneNamespace Convention new
		unit:	0.08;
		basis:
		(
			sceneNamespace Affine
				scaleX:	1
				y:	1
				z:	-1
		);
		yourself.
]

{ #category : 'converting' }
ReaderScenePmxRudesheim >> partOf: aSourceMikuSurfModel
textures: aTextureArray
reader: aReaderPmxFileScenePmxRudesheim [
	^
	(
		self
			partOf:	aSourceMikuSurfModel
			textures:	aTextureArray
	)
		edgeScales:
		(
			self
				edgeScalesOf:	aSourceMikuSurfModel
		);
		sphericalDeform:
		(
			Rudesheim Scene SphericalDeform
				fromPmxFile:	aReaderPmxFileScenePmxRudesheim
		);
		yourself.
]

{ #category : 'converting' }
ReaderScenePmxRudesheim >> edgeScalesOf: aMikuSurfModel [
	"the ninth number of the 36 byte vertex"
	|
		source
		bytes
	|

	source := aMikuSurfModel vertexData.

	bytes :=
		ByteArray
			new:	source size // 9.

	0
		to:	bytes size // 4 - 1
		do:
		[ :each |
			bytes
				replaceFrom:	each * 4 + 1
				to:	( each + 1 ) * 4
				with:	source
				startingAt:	each * 36 + 33.
		].

	^ bytes.
]

{ #category : 'converting' }
ReaderScenePmxRudesheim >> rigBoneOf: aMikuSurfBone
solvers: aSolverArray [
	(
		aMikuSurfBone flags
			anyMask:	16r80
	)
		ifTrue:
		[
			Error
				signal:	'local append is not supported: ' , aMikuSurfBone name.
		].

	^ Rudesheim Scene Vmd RigBone
		fromPmxBone:	aMikuSurfBone
		solvers:	aSolverArray.
]

{ #category : 'reading' }
ReaderScenePmxRudesheim >> readRig: aFileReference [
	|
		pmxReader
		pmxModel
		sceneNamespace
	|

	sceneNamespace := Rudesheim Scene.

	pmxReader :=
		sceneNamespace PMX File
			onFile:	aFileReference.

	pmxModel := pmxReader read.

	^ sceneNamespace Vmd Rig new
		bones:
		(
			pmxModel bones asArray
				collectWithIndex:
				[ :each :index |
					self
						rigBoneOf:	each
						solvers:
						(
							pmxReader solvers
								at:	index
						).
				]
		);
		morphNames:
		(
			pmxModel morphs asArray
				collect:
				[ :each |
					each name.
				]
		);
		convention:	self convention;
		yourself.
]

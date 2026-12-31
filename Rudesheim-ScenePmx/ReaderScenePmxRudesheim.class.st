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
ReaderScenePmxRudesheim >> partOf: aSourceMikuSurfModel textures: aTextureArray [
	^ self class partOf: aSourceMikuSurfModel textures: aTextureArray.
]

{ #category : 'converting' }
ReaderScenePmxRudesheim class >> partOf: aSourceMikuSurfModel textures: aTextureArray [
	|
		part
		pick
	|

	part := SourcePartSceneRudesheim new.
	Rudesheim Scene Attribute all do:
	[ :each |
		each SourcePart write: (each PMX read: aSourceMikuSurfModel) to: part.
	].
	pick :=
	[ :index |
		|
			found
		|

		found := #().
		-1 < index ifTrue: [ found := { aTextureArray at: index + 1 } ].
		found.
	].

	^ part
		indices: aSourceMikuSurfModel indexData;
		materials:
		(
			aSourceMikuSurfModel materials asArray collect:
			[ :each |
				MaterialSceneRudesheim new
					name: each name;
					indexStart: each indexStart;
					indexCount: each indexCount;
					diffuse: each diffuse asArray;
					ambient: each ambient asArray;
					edgeColor: each edgeColor asArray;
					edgeWidth: each edgeSize * 0.025;
					isEdged: (each flags anyMask: 16);
					isDoubleSided: (each flags anyMask: 1);
					baseTextures: (pick value: each textureIndex);
					sphereTextures: (pick value: each sphereIndex);
					toonTextures: (pick value: each toonIndex);
					sphereMode: each sphereMode;
					yourself.
			]
		);
		morphs:
		(
			aSourceMikuSurfModel morphs asArray collect:
			[ :morph |
				MorphSceneRudesheim new
					name: morph name;
					vertexIndices: (BytesSceneRudesheim bytesOfIntegers: (morph offsets asArray collect: [ :each | each first ]));
					deltas:
					(
						BytesSceneRudesheim bytesOfFloats:
							(morph offsets asArray flatCollect: [ :each | { each second. each third. each fourth negated } ])
					);
					yourself.
			]
		);
		yourself.
]

{ #category : 'converting' }
ReaderScenePmxRudesheim >> bonesOf: aMikuSurfModel [
	^ self class bonesOf: aMikuSurfModel.
]

{ #category : 'converting' }
ReaderScenePmxRudesheim class >> bonesOf: aMikuSurfModel [
	^ aMikuSurfModel bones asArray collect:
	[ :each |
		SourceBoneSceneRudesheim new
			name: each name;
			parent: each parent;
			rest:
			(
				AffineSceneRudesheim rows:
					{ 1. 0. 0. each head first. 0. 1. 0. each head second. 0. 0. 1. each head third negated }
			);
			yourself.
	].
]

{ #category : 'reading' }
ReaderScenePmxRudesheim >> read: aSourceFileReference entry: aSourceManifestEntrySceneRudesheim [
	|
		pmxReader
		pmxModel
		textures
		sourceModel
	|

	pmxReader := MikuSurfPmxReader onFile: aSourceFileReference.
	pmxModel := pmxReader
		appliedMaterialMorphNames: aSourceManifestEntrySceneRudesheim appliedMorphNames;
		read.
	textures := pmxModel textures asArray collect:
	[ :each |
		TextureSceneRudesheim new
			extent: each width @ each height;
			pixels: each pixels;
			isClamped: each width <= 32;
			yourself.
	].
	sourceModel := SourceModelSceneRudesheim new
		convention:
		(
			ConventionSceneRudesheim new
				unit: 0.08;
				basis: (AffineSceneRudesheim scaleX: 1 y: 1 z: -1);
				yourself
		);
		parts: { self partOf: pmxModel textures: textures };
		bones: (self bonesOf: pmxModel);
		yourself.
	(PhysicsReaderScenePmxRudesheim on: pmxReader) readInto: sourceModel.

	^ sourceModel.
]

# Scene-Rudesheim-Pharo

3D graphics models and motions for Pharo: import from source files into a [Soil](https://github.com/ApptiveGrid/Soil) database, and read them back in a form that goes to the GPU with little conversion.

```smalltalk
Metacello new
	repository: 'github://devid-rudesheim/Scene-Rudesheim-Pharo:main';
	baseline: 'RudesheimScene';
	load: #( 'import' ).
```

| group | packages | use |
|---|---|---|
| `core` (default) | Rudesheim-Scene | asset classes, catalog, store, posing. Needed at run time |
| `import` | + Rudesheim-Scene-Import, Rudesheim-Scene-Gltf, Rudesheim-Scene-Fbx, Rudesheim-Scene-Vmd, Rudesheim-Scene-Pmx | building a database from glTF, FBX and PMX files and VMD motions |
| `pmx` | same as `import` | kept for scripts that ask for it |
| `tests` | core, Rudesheim-Scene-Import, Rudesheim-Scene-Gltf, Rudesheim-Scene-Fbx, Rudesheim-Scene-Vmd, Rudesheim-Scene-Pmx, Rudesheim-Scene-Tests | |

## Converting: building a database

Done once, on the development side, with the `import` group.

A manifest (STON) lists the sources. Paths are relative to the manifest. The manifest is data, so it names the entry classes directly: STON cannot go through the namespace.

```smalltalk
[
	ManifestEntrySceneRudesheim {
		#name : 'CesiumMan',
		#path : 'CesiumMan.glb',
		#license : 'CC-BY-4.0 (Cesium)'
	},
	ManifestMotionEntrySceneRudesheim {
		#name : 'CesiumMan walk',
		#path : 'CesiumMan.glb',
		#license : 'CC-BY-4.0 (Cesium)',
		#frameRate : 24,
		#isLooping : true
	}
]
```

Smalltalk code reaches the classes through `Rudesheim Scene`. With `manifest.ston` and `CesiumMan.glb` in one folder:

```smalltalk
| folder catalog |
folder := 'assets' asFileReference.
catalog := (Rudesheim Scene Builder onManifest: folder / 'manifest.ston') buildInto: folder / 'assets.soil'.
catalog graphicsModelNames. "#('CesiumMan')"
catalog motionNames. "#('CesiumMan walk')"
```

### Objects of the application

A builder can be given an object that answers `attachmentsFor:` a graphics model with the objects the application wants made once, while the database is built. Each answers its `name`; they are read back with `attachmentNamed:`. Their classes must be loaded to read them.

```smalltalk
(Rudesheim Scene Builder onManifest: manifest attachments: myRigBook) buildInto: database.
```

### glTF files

Triangle meshes with up to four joints per vertex, morph targets, any number of skins and the metallic roughness materials (base colour, metallic, roughness, normal, occlusion, emission, alpha mode) are read. Animations may step, be linear or follow a cubic spline. Files that require an extension are rejected.

### FBX models

A binary FBX file (version before 7500) is read as a still model: the manifest entry is the same as for glTF.

```smalltalk
ManifestEntrySceneRudesheim {
	#name : 'vending machine',
	#path : 'FBX/SM_VendingMachine_01.fbx',
	#license : '...'
}
```

Meshes and materials are read with their base colour, normal and emission pictures, and `T_X_ORM.png` (occlusion, roughness, metallic) when it lies beside `T_X_BaseColor.png`. Pictures are looked for beside the file, in a `Textures` folder beside it, or in one next to its folder (the path stored in the file is not used). Objects named `UBX_...` are collision boxes: they are not drawn but kept as still box bodies in `model bodies` (shape 1, sizes are half extents); a box that does not lie along the axes is rejected. Only Y up, +Z front files without pivots or pre-rotations are supported; skeletons and animation are not read. Pictures are stored at full size, so large ones make a large database.

### PMX models

A PMX 2.0 file is read with its pictures (BMP and TGA, from paths inside the model folder), rigid bodies and joints. Vertex and group morphs are kept; material morphs named in `appliedMorphNames` of the manifest entry are applied while reading. Bone and texture coordinate morphs are not read, and 2.1 soft bodies are rejected.

### VMD motions

A VMD motion names the model it moves with `modelPath` (PMX):

```smalltalk
ManifestMotionEntrySceneRudesheim {
	#name : 'dance',
	#path : 'dance.vmd',
	#modelPath : 'model.pmx',
	#license : '...'
}
```

Inverse kinematics and appended (付与) transforms are solved while importing and baked into the motion, so playback needs neither. Bones that physics drives get the inverse kinematics result; a physics simulation at run time replaces it. Local append is rejected; camera and light keys, external parents and fixed or local bone axes are not read.

## Drawing: reading a database

The `core` group is enough. Read what is drawn inside `readDo:`; parts of a model stored as shared objects are loaded when first touched, so touch them there.

```smalltalk
| model motion pose |
(Rudesheim Scene Store onPath: 'assets/assets.soil' asFileReference) readDo: [ :catalog |
	model := (catalog graphicsModelNamed: 'CesiumMan') yourself.
	motion := (catalog motionNamed: 'CesiumMan walk') yourself.
	pose := Rudesheim Scene Pose skeleton: model skeleton yourself motion: motion.
	model textures.
	pose paletteAt: 0 ].
```

Once, when setting up the GPU buffers. Every column is a `ByteArray` to upload as it is:

```smalltalk
| vertices |
vertices := model vertices.
vertices positions. "float32 x 3 per vertex"
vertices normals. "float32 x 3"
vertices textureCoordinates. "float32 x 2"
vertices jointIndices. "uint16 x 4"
vertices jointWeights. "float32 x 4"
model indices. "uint32, three per triangle"
model materials do: [ :material |
	material indexStart. "first index of the range to draw"
	material indexCount.
	material diffuse. "RGBA"
	material baseTextures do: [ :texture | "empty or one element"
		texture extent.
		texture pixels ]. "RGBA8"
	"the same kind of collection; only the FBX import fills these"
	material normalTextures. "linear, OpenGL style"
	material ormTextures. "linear: red occlusion, green roughness, blue metallic"
	material emissiveTextures. "sRGB"
	material emissive. "RGB"
	material emissiveStrength. "multiplies emissive in linear light"
	material metallic. "0..1"
	material roughness. "0..1"
	material isMasked. "cut out texels with little alpha"
	material isBlended ]. "draw translucent"
```

Every frame:

```smalltalk
| palette weights |
palette := pose paletteAt: seconds. "float32 3 x 4 rows, one matrix per joint of model skeleton"
weights := motion morphWeightsAt: seconds. "morph name -> weight, for the morphs of model morphs"
```

`paletteAt:` moves the joints only; applying the morph weights to the vertices is left to the renderer.

The database is generated from the source files and is rebuilt as a whole. Do not commit it.

## Stage

Where things start and how the ground lies, written by hand in STON and kept in a catalog beside the models.

```smalltalk
catalog := Rudesheim Scene Catalog new.
catalog addStage: (Rudesheim Scene Stage read: aStageFile).
(Rudesheim Scene Store onPath: aDirectory) write: catalog.

(Rudesheim Scene Store onPath: aDirectory) readDo: [ :stored |
	(stored stageNamed: 'beach') placementsOfKind: #start ].
```

A stage holds placements (`kind`, `position`, `yaw`, `properties`) and named paths (lists of points).

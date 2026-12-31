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
| `import` | + Rudesheim-Scene-Import, Rudesheim-SceneGltf, Rudesheim-SceneVmd | building a database from glTF files and VMD motions |
| `pmx` | + Rudesheim-ScenePmx | PMX files. Needs the `MikuSurf` package (`MikuSurfPmxReader`), which is not part of this repository: load it first |
| `tests` | core, Rudesheim-Scene-Import, Rudesheim-SceneGltf, Rudesheim-SceneVmd, Rudesheim-Scene-Tests | |

## Building a database

A manifest (STON) lists the sources. Paths are relative to the manifest.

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

```smalltalk
(Rudesheim Scene Builder onManifest: aFolder / 'manifest.ston') buildInto: aFolder / 'assets.soil'.
(Rudesheim Scene Store onPath: aFolder / 'assets.soil') readDo:
[ :catalog |
	| model |
	model := catalog graphicsModelNamed: 'CesiumMan'.
	(Rudesheim Scene Pose skeleton: model skeleton motion: (catalog motionNamed: 'CesiumMan walk')) paletteAt: 0.5.
].
```

### VMD motions

A VMD motion names the model it moves with `modelPath` (needs the `pmx` group to read that model):

```smalltalk
ManifestMotionEntrySceneRudesheim {
	#name : 'dance',
	#path : 'dance.vmd',
	#modelPath : 'model.pmx',
	#license : '...'
}
```

Inverse kinematics and appended (付与) transforms are solved while importing and baked into the motion, so playback needs neither. Bones that physics drives get the inverse kinematics result; a physics simulation at run time replaces it. Local append is rejected; camera and light keys, external parents and fixed or local bone axes are not read.

The database is generated from the source files and is rebuilt as a whole. Do not commit it.

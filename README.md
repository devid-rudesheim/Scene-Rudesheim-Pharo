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
| `import` | + Rudesheim-Scene-Import, Rudesheim-SceneGltf | building a database from glTF files |
| `pmx` | + Rudesheim-ScenePmx | PMX files. Needs the `MikuSurf` package (`MikuSurfPmxReader`), which is not part of this repository: load it first |
| `tests` | core, Rudesheim-Scene-Import, Rudesheim-Scene-Tests | |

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
(BuilderSceneRudesheim onManifest: aFolder / 'manifest.ston') buildInto: aFolder / 'assets.soil'.
(StoreSceneRudesheim onPath: aFolder / 'assets.soil') readDo:
[ :catalog |
	| model |
	model := catalog graphicsModelNamed: 'CesiumMan'.
	(PoseSceneRudesheim skeleton: model skeleton motion: (catalog motionNamed: 'CesiumMan walk')) paletteAt: 0.5.
].
```

The database is generated from the source files and is rebuilt as a whole. Do not commit it.

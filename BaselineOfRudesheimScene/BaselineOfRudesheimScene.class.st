Class {
	#name : 'BaselineOfRudesheimScene',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfRudesheimScene',
	#package : 'BaselineOfRudesheimScene'
}

{ #category : 'baselines' }
BaselineOfRudesheimScene >> baseline: spec [
	<baseline>

	spec
		for:	#common
		do:
		[
			spec
				baseline:	'RudesheimKernel'
				with:
				[
					spec
						repository:	'github://devid-rudesheim/Kernel-Rudesheim-Pharo:develop'.
				];
				baseline:	'RudesheimUtility'
				with:
				[
					spec
						repository:	'github://devid-rudesheim/Utility-Rudesheim-Pharo:develop'.
				];
				baseline:	'Soil'
				with:
				[
					spec
						repository:	'github://ApptiveGrid/Soil:v6/src'.
				];
				package:	'Rudesheim-Scene'
				with:
				[
					spec
						requires:	#( 'Soil' 'RudesheimKernel' 'RudesheimUtility' ).
				];
				package:	'Rudesheim-Scene-Import'
				with:
				[
					spec
						requires:	#( 'Rudesheim-Scene' ).
				];
				package:	'Rudesheim-SceneGltf'
				with:
				[
					spec
						requires:	#( 'Rudesheim-Scene-Import' ).
				];
				package:	'Rudesheim-SceneVmd'
				with:
				[
					spec
						requires:	#( 'Rudesheim-Scene-Import' ).
				];
				package:	'Rudesheim-ScenePmx'
				with:
				[
					spec
						requires:	#( 'Rudesheim-SceneVmd' ).
				];
				package:	'Rudesheim-Scene-Tests'
				with:
				[
					spec
						requires:	#( 'Rudesheim-SceneGltf' 'Rudesheim-SceneVmd' ).
				];
				group:	#core
				with:	#( 'Rudesheim-Scene' );
				group:	#import
				with:	#( #core 'Rudesheim-Scene-Import' 'Rudesheim-SceneGltf' 'Rudesheim-SceneVmd' );
				group:	#pmx
				with:	#( #import 'Rudesheim-ScenePmx' );
				group:	#tests
				with:	#( #core 'Rudesheim-Scene-Tests' );
				group:	#default
				with:	#( #core ).
		].
]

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
				package:	'Rudesheim-Scene-Gltf'
				with:
				[
					spec
						requires:	#( 'Rudesheim-Scene-Import' ).
				];
				package:	'Rudesheim-Scene-Fbx'
				with:
				[
					spec
						requires:	#( 'Rudesheim-Scene-Import' ).
				];
				package:	'Rudesheim-Scene-Vmd'
				with:
				[
					spec
						requires:	#( 'Rudesheim-Scene-Import' ).
				];
				package:	'Rudesheim-Scene-Pmx'
				with:
				[
					spec
						requires:	#( 'Rudesheim-Scene-Vmd' ).
				];
				package:	'Rudesheim-Scene-Tests'
				with:
				[
					spec
						requires:	#( 'Rudesheim-Scene-Gltf' 'Rudesheim-Scene-Vmd' 'Rudesheim-Scene-Fbx' 'Rudesheim-Scene-Pmx' ).
				];
				group:	#core
				with:	#( 'Rudesheim-Scene' );
				group:	#import
				with:	#( #core 'Rudesheim-Scene-Import' 'Rudesheim-Scene-Gltf' 'Rudesheim-Scene-Vmd' 'Rudesheim-Scene-Fbx' 'Rudesheim-Scene-Pmx' );
				group:	#pmx
				with:	#( #import );
				group:	#tests
				with:	#( #core 'Rudesheim-Scene-Tests' );
				group:	#default
				with:	#( #core ).
		].
]

Extension { #name : 'MotionSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Import' }
MotionSceneRudesheim class >> fromConverter: aMotionConverterSceneRudesheim [
	^ self new
		initializeFromConverter:	aMotionConverterSceneRudesheim;
		yourself.
]

{ #category : '*Rudesheim-Scene-Import' }
MotionSceneRudesheim >> initializeFromConverter: aMotionConverterSceneRudesheim [
	|
		sourceMotion
		times
	|

	sourceMotion := aMotionConverterSceneRudesheim sourceMotion.
	times := aMotionConverterSceneRudesheim times.

	self
		name:	sourceMotion name;
		source:	sourceMotion source;
		license:	sourceMotion license;
		contentHash:	sourceMotion contentHash;
		frameRate:	sourceMotion frameRate;
		isLooping:	sourceMotion isLooping;
		frameCount:	times size;
		boneTracks:
		(
			aMotionConverterSceneRudesheim
				boneTracks:
				(
					times
						collect:
						[ :each |
							aMotionConverterSceneRudesheim
								differencesAt:	each.
						]
				)
		);
		morphTracks:	aMotionConverterSceneRudesheim morphTracks.
]

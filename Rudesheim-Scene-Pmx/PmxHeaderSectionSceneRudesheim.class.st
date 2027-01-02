"
The signature, the sizes of the indices and the names of the model.
"
Class {
	#name : 'PmxHeaderSectionSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TReadWriteSceneRudesheim + TShouldntNewRudesheim',
	#classTraits : 'TReadWriteSceneRudesheim classTrait + TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
PmxHeaderSectionSceneRudesheim class >> read: aDocumentScenePmxRudesheim [
	|
		settings
	|

	(
		aDocumentScenePmxRudesheim
			next:	4
	) asString = 'PMX '
		ifFalse:
		[
			self
				error:	'not a PMX file'.
		].

	"the version"
	aDocumentScenePmxRudesheim
		skip:	4.

	settings :=
		aDocumentScenePmxRudesheim
			next:
			(
				aDocumentScenePmxRudesheim
					nextUnsigned:	1
			).

	"names and comments of the model"
	4
		timesRepeat:
		[
			aDocumentScenePmxRudesheim
				skip:
				(
					aDocumentScenePmxRudesheim
						nextSigned:	4
				).
		].

	^ settings.
]

{ #category : 'writing' }
PmxHeaderSectionSceneRudesheim class >> write: aByteArray
to: aTargetDocumentScenePmxRudesheim [
	aTargetDocumentScenePmxRudesheim
		settings:	aByteArray.
]

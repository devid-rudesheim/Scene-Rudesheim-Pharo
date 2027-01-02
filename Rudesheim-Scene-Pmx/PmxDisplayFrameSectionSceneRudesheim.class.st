"
The display frames are not read: passed over.
"
Class {
	#name : 'PmxDisplayFrameSectionSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'reading' }
PmxDisplayFrameSectionSceneRudesheim class >> readFrom: aDocumentScenePmxRudesheim
into: aPhysicsReaderScenePmxRudesheim [
	(
		aDocumentScenePmxRudesheim
			nextSigned:	4
	)
		timesRepeat:
		[
			"the name and the English name"
			2
				timesRepeat:
				[
					aDocumentScenePmxRudesheim nextText.
				].

			aDocumentScenePmxRudesheim
				skip:	1.

			(
				aDocumentScenePmxRudesheim
					nextSigned:	4
			)
				timesRepeat:
				[
					|
						size
					|

					size := aDocumentScenePmxRudesheim morphIndexSize.

					0 =
					(
						aDocumentScenePmxRudesheim
							nextUnsigned:	1
					)
						ifTrue:
						[
							size := aDocumentScenePmxRudesheim boneIndexSize.
						].

					aDocumentScenePmxRudesheim
						skip:	size.
				].
		].
]

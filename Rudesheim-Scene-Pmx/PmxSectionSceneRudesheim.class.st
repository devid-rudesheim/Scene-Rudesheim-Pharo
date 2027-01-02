"
The parts a PMX file has, in the order of the file.
"
Class {
	#name : 'PmxSectionSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Pmx-Reading',
	#package : 'Rudesheim-Scene-Pmx',
	#tag : 'Reading'
}

{ #category : 'accessing' }
PmxSectionSceneRudesheim class >> all [
	"the parts of the model"
	|
		sectionClass
	|

	sectionClass := Rudesheim Scene Section.

	^
	{
		sectionClass Header.
		sectionClass Vertex.
		sectionClass Index.
		sectionClass Texture.
		sectionClass Material.
		sectionClass Bone.
		sectionClass Morph
	}.
]

{ #category : 'accessing' }
PmxSectionSceneRudesheim class >> physics [
	"the parts after the model"
	|
		sectionClass
	|

	sectionClass := Rudesheim Scene Section.

	^
	{
		sectionClass DisplayFrame.
		sectionClass Body.
		sectionClass Joint
	}.
]

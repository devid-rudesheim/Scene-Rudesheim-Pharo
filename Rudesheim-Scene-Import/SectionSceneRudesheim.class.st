"
A part of a model file, independent of any format. Each format reaches it through its own accessor (PMX is an extension of its package) and defines which parts it has, in the order of its files.
"
Class {
	#name : 'SectionSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Import-Source',
	#package : 'Rudesheim-Scene-Import',
	#tag : 'Source'
}

{ #category : 'accessing' }
SectionSceneRudesheim class >> Header [
	^ HeaderSectionSceneRudesheim.
]

{ #category : 'accessing' }
SectionSceneRudesheim class >> Vertex [
	^ VertexSectionSceneRudesheim.
]

{ #category : 'accessing' }
SectionSceneRudesheim class >> Index [
	^ IndexSectionSceneRudesheim.
]

{ #category : 'accessing' }
SectionSceneRudesheim class >> Texture [
	^ TextureSectionSceneRudesheim.
]

{ #category : 'accessing' }
SectionSceneRudesheim class >> Material [
	^ MaterialSectionSceneRudesheim.
]

{ #category : 'accessing' }
SectionSceneRudesheim class >> Bone [
	^ BoneSectionSceneRudesheim.
]

{ #category : 'accessing' }
SectionSceneRudesheim class >> Morph [
	^ MorphSectionSceneRudesheim.
]

{ #category : 'accessing' }
SectionSceneRudesheim class >> DisplayFrame [
	^ DisplayFrameSectionSceneRudesheim.
]

{ #category : 'accessing' }
SectionSceneRudesheim class >> Body [
	^ BodySectionSceneRudesheim.
]

{ #category : 'accessing' }
SectionSceneRudesheim class >> Joint [
	^ JointSectionSceneRudesheim.
]

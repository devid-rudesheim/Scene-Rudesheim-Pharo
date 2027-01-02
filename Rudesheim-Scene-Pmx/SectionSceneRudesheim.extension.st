Extension { #name : 'SectionSceneRudesheim' }

{ #category : '*Rudesheim-Scene-Pmx' }
SectionSceneRudesheim class >> allPMX [
	"the parts of the model, in the order of a PMX file"
	^
	{
		self Header.
		self Vertex.
		self Index.
		self Texture.
		self Material.
		self Bone.
		self Morph
	}.
]

{ #category : '*Rudesheim-Scene-Pmx' }
SectionSceneRudesheim class >> physicsPMX [
	"the parts after the model, in the order of a PMX file"
	^
	{
		self DisplayFrame.
		self Body.
		self Joint
	}.
]

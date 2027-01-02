"
The namespace of the classes for FBX.
"
Class {
	#name : 'FbxSceneRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-Namespace',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Namespace'
}

{ #category : 'namespace' }
FbxSceneRudesheim class >> Document [
	^ DocumentSceneFbxRudesheim.
]

{ #category : 'namespace' }
FbxSceneRudesheim class >> Mesh [
	^ MeshSceneFbxRudesheim.
]

{ #category : 'namespace' }
FbxSceneRudesheim class >> Node [
	^ NodeSceneFbxRudesheim.
]

{ #category : 'namespace' }
FbxSceneRudesheim class >> Property [
	^ PropertySceneFbxRudesheim.
]

{ #category : 'namespace' }
FbxSceneRudesheim class >> Reader [
	^ ReaderSceneFbxRudesheim.
]

{ #category : 'namespace' }
FbxSceneRudesheim class >> TextureFiles [
	^ TextureFilesSceneFbxRudesheim.
]

{ #category : 'namespace' }
FbxSceneRudesheim class >> Unsupported [
	^ UnsupportedSceneFbxRudesheim.
]

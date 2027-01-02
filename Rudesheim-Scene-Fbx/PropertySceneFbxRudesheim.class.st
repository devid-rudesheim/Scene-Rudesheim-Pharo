"
The namespace of the types of the properties of an FBX record.
"
Class {
	#name : 'PropertySceneFbxRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Scene-Fbx-Property',
	#package : 'Rudesheim-Scene-Fbx',
	#tag : 'Property'
}

{ #category : 'namespace' }
PropertySceneFbxRudesheim class >> Boolean [
	^ BooleanPropertySceneFbxRudesheim.
]

{ #category : 'namespace' }
PropertySceneFbxRudesheim class >> Byte [
	^ BytePropertySceneFbxRudesheim.
]

{ #category : 'namespace' }
PropertySceneFbxRudesheim class >> Short [
	^ ShortPropertySceneFbxRudesheim.
]

{ #category : 'namespace' }
PropertySceneFbxRudesheim class >> Integer [
	^ IntegerPropertySceneFbxRudesheim.
]

{ #category : 'namespace' }
PropertySceneFbxRudesheim class >> Long [
	^ LongPropertySceneFbxRudesheim.
]

{ #category : 'namespace' }
PropertySceneFbxRudesheim class >> Float [
	^ FloatPropertySceneFbxRudesheim.
]

{ #category : 'namespace' }
PropertySceneFbxRudesheim class >> Double [
	^ DoublePropertySceneFbxRudesheim.
]

{ #category : 'namespace' }
PropertySceneFbxRudesheim class >> String [
	^ StringPropertySceneFbxRudesheim.
]

{ #category : 'namespace' }
PropertySceneFbxRudesheim class >> Raw [
	^ RawPropertySceneFbxRudesheim.
]

{ #category : 'namespace' }
PropertySceneFbxRudesheim class >> Array [
	^ ArrayPropertySceneFbxRudesheim.
]

{ #category : 'accessing' }
PropertySceneFbxRudesheim class >> byCode [
	"the type of each code of a property"
	|
		scalars
		arrays
	|

	scalars :=
	{
		self Boolean.
		self Short.
		self Integer.
		self Long.
		self Float.
		self Double.
		self String.
		self Raw
	}
		collect:
		[ :each |
			each code -> each.
		].

	arrays :=
	{
		self Byte.
		self Integer.
		self Long.
		self Float.
		self Double
	}
		collect:
		[ :each |
			each arrayCode ->
			(
				self Array
					element:	each
			).
		].

	^ ( scalars , arrays ) asDictionary.
]

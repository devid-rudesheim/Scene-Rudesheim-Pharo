"
The keys of a VMD file by the Shift-JIS bytes of their names, in file coordinates, 30 frames a second.
"
Class {
	#name : 'DocumentSceneVmdRudesheim',
	#superclass : 'Object',
	#instVars : [
		'bytes',
		'position',
		'boneKeys',
		'morphKeys',
		'switchKeys'
	],
	#category : 'Rudesheim-SceneVmd-Reading',
	#package : 'Rudesheim-SceneVmd',
	#tag : 'Reading'
}

{ #category : 'defaults' }
DocumentSceneVmdRudesheim >> defaultBytes [
	^ self
		error:	'bytes is not set'.
]

{ #category : 'accessing' }
DocumentSceneVmdRudesheim >> bytes [
	^ bytes
		ifNil:
		[
			bytes := self defaultBytes.
		].
]

{ #category : 'defaults' }
DocumentSceneVmdRudesheim >> defaultPosition [
	^ 0.
]

{ #category : 'accessing' }
DocumentSceneVmdRudesheim >> position [
	^ position
		ifNil:
		[
			position := self defaultPosition.
		].
]

{ #category : 'accessing' }
DocumentSceneVmdRudesheim >> position: anInteger [
	position := anInteger.
]

{ #category : 'defaults' }
DocumentSceneVmdRudesheim >> defaultBoneKeys [
	^ Dictionary new.
]

{ #category : 'accessing' }
DocumentSceneVmdRudesheim >> boneKeys [
	^ boneKeys
		ifNil:
		[
			boneKeys := self defaultBoneKeys.
		].
]

{ #category : 'accessing' }
DocumentSceneVmdRudesheim >> boneKeys: aDictionary [
	boneKeys := aDictionary.
]

{ #category : 'defaults' }
DocumentSceneVmdRudesheim >> defaultMorphKeys [
	^ Dictionary new.
]

{ #category : 'accessing' }
DocumentSceneVmdRudesheim >> morphKeys [
	^ morphKeys
		ifNil:
		[
			morphKeys := self defaultMorphKeys.
		].
]

{ #category : 'accessing' }
DocumentSceneVmdRudesheim >> morphKeys: aDictionary [
	morphKeys := aDictionary.
]

{ #category : 'defaults' }
DocumentSceneVmdRudesheim >> defaultSwitchKeys [
	^ Dictionary new.
]

{ #category : 'accessing' }
DocumentSceneVmdRudesheim >> switchKeys [
	^ switchKeys
		ifNil:
		[
			switchKeys := self defaultSwitchKeys.
		].
]

{ #category : 'accessing' }
DocumentSceneVmdRudesheim >> switchKeys: aDictionary [
	switchKeys := aDictionary.
]

{ #category : 'instance creation' }
DocumentSceneVmdRudesheim class >> on: aByteArray [
	^ self new
		setBytes:	aByteArray;
		yourself.
]

{ #category : 'reading' }
DocumentSceneVmdRudesheim >> next: aCountInteger [
	|
		start
	|

	start := self position.

	self bytes size < ( start + aCountInteger )
		ifTrue:
		[
			Error
				signal:	'unexpected end of the VMD file'.
		].

	self
		position:	start + aCountInteger.

	^ self bytes
		copyFrom:	start + 1
		to:	start + aCountInteger.
]

{ #category : 'reading' }
DocumentSceneVmdRudesheim >> nextUnsigned: aSizeInteger [
	^
	(
		self
			next:	aSizeInteger
	)
		integerAt:	1
		size:	aSizeInteger
		signed:	false.
]

{ #category : 'reading' }
DocumentSceneVmdRudesheim >> nextFloats: aCountInteger [
	|
		read
	|

	read :=
		self
			next:	aCountInteger * 4.

	^
	(
		0
			to:	aCountInteger - 1
	) asArray
		collect:
		[ :each |
			read
				float32AtOffset:	each * 4.
		].
]

{ #category : 'reading' }
DocumentSceneVmdRudesheim >> nextName: aLengthInteger [
	"the Shift-JIS bytes up to the zero"
	^ self
		upToZero:
		(
			self
				next:	aLengthInteger
		).
]

{ #category : 'reading' }
DocumentSceneVmdRudesheim >> nextCount [
	"a file may end after any section"
	self bytes size < ( self position + 4 )
		ifTrue:
		[
			^ 0.
		].

	^ self
		nextUnsigned:	4.
]

{ #category : 'building' }
DocumentSceneVmdRudesheim >> keys: aByteArray
in: aDictionary [
	^ aDictionary
		at:	aByteArray
		ifAbsentPut:
		[
			Rudesheim Scene Vmd Keys new.
		].
]

{ #category : 'reading' }
DocumentSceneVmdRudesheim >> readBoneKey [
	|
		name
		sceneNamespace
		vmdClass
	|

	sceneNamespace := Rudesheim Scene.
	vmdClass := sceneNamespace Vmd.

	name :=
		self
			nextName:	15.

	(
		self
			keys:	name
			in:	self boneKeys
	)
		add:
		(
			vmdClass BoneKey
				frame:
				(
					self
						nextUnsigned:	4
				)
				position:
				(
					self
						nextFloats:	3
				)
				rotation:
				(
					sceneNamespace Quaternion
						normalized:
						(
							self
								nextFloats:	4
						)
				)
				curves:
				(
					self
						curvesFrom:
						(
							self
								next:	64
						)
				)
		).
]

{ #category : 'reading' }
DocumentSceneVmdRudesheim >> readMorphKey [
	|
		name
	|

	name :=
		self
			nextName:	15.

	(
		self
			keys:	name
			in:	self morphKeys
	)
		add:
		(
			Rudesheim Scene Vmd MorphKey
				frame:
				(
					self
						nextUnsigned:	4
				)
				weight:
				(
					self
						nextFloats:	1
				) first
		).
]

{ #category : 'reading' }
DocumentSceneVmdRudesheim >> readSwitchFrame [
	|
		frame
		switchKeyVmdClass
	|

	switchKeyVmdClass := Rudesheim Scene Vmd SwitchKey.

	frame :=
		self
			nextUnsigned:	4.

	self
		next:	1.

	self nextCount
		timesRepeat:
		[
			|
				name
			|

			name :=
				self
					nextName:	20.

			(
				self
					keys:	name
					in:	self switchKeys
			)
				add:
				(
					switchKeyVmdClass
						frame:	frame
						isEnabled:
						(
							self
								nextUnsigned:	1
						) = 1
				).
		].
]

{ #category : 'reading' }
DocumentSceneVmdRudesheim >> read [
	"camera, light and self shadow keys are passed over"
	|
		signature
		nameLength
	|

	signature :=
		self
			upToZero:
			(
				self
					next:	30
			).

	(
		signature asString
			beginsWith:	'Vocaloid Motion Data'
	)
		ifFalse:
		[
			Error
				signal:	'not a VMD file'.
		].

	nameLength := 20.

	(
		signature asString
			beginsWith:	'Vocaloid Motion Data file'
	)
		ifTrue:
		[
			nameLength := 10.
		].

	self
		next:	nameLength.

	self nextCount
		timesRepeat:
		[
			self readBoneKey.
		].

	self nextCount
		timesRepeat:
		[
			self readMorphKey.
		].

	#( 61 28 9 )
		do:
		[ :size |
			self nextCount
				timesRepeat:
				[
					self
						next:	size.
				].
		].

	self nextCount
		timesRepeat:
		[
			self readSwitchFrame.
		].

	{
		self boneKeys.
		self morphKeys.
		self switchKeys
	}
		do:
		[ :each |
			each
				do:
				[ :keys |
					keys sort.
				].
		].
]

{ #category : 'accessing' }
DocumentSceneVmdRudesheim >> lastFrame [
	^ self boneKeys values , self morphKeys values
		inject:	0
		into:
		[ :last :each |
			last
				max:	each lastFrame.
		].
]

{ #category : 'private' }
DocumentSceneVmdRudesheim >> upToZero: aByteArray [
	|
		end
	|

	end :=
		aByteArray
			indexOf:	0.

	end = 0
		ifTrue:
		[
			^ aByteArray.
		].

	^ aByteArray
		first:	end - 1.
]

{ #category : 'reading' }
DocumentSceneVmdRudesheim >> curvesFrom: aByteArray [
	|
		curveVmdClass
	|

	curveVmdClass := Rudesheim Scene Vmd Curve.

	^ #( 1 17 33 49 )
		collect:
		[ :each |
			curveVmdClass
				bytes:	aByteArray
				at:	each.
		].
]

{ #category : 'initialization' }
DocumentSceneVmdRudesheim >> setBytes: aByteArray [
	bytes := aByteArray.
	self read.
]

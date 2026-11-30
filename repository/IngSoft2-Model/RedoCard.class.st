"
A card that mimics the effect of the last played card, regardless of its type (instant or permanent)
"
Class {
	#name : 'RedoCard',
	#superclass : 'Card',
	#instVars : [
		'owner'
	],
	#category : 'IngSoft2-Model-Card-Instantaneous',
	#package : 'IngSoft2-Model',
	#tag : 'Card-Instantaneous'
}

{ #category : 'instance creation' }
RedoCard class >> ownedBy: aShip [

	^ self new initializeOwnedBy: aShip
]

{ #category : 'instance creation' }
RedoCard class >> ownedBy: aShip targetedTo: aTargetShip [

	^ self new initializeOwnedBy: aShip
]

{ #category : 'instance creation' }
RedoCard class >> withoutOwner [

	^ self new initializeOwnedBy: NullShip new
]

{ #category : 'initialization' }
RedoCard >> initializeOwnedBy: aShip [
	
	owner := aShip
]

{ #category : 'initialization' }
RedoCard >> initializeOwnedBy: aShip targetedTo: aTargetShip [

	self initializeOwnedBy: aShip
]

{ #category : 'testing' }
RedoCard >> isPermanent [

	^ false
]

{ #category : 'accessing' }
RedoCard >> name [

	^ 'Redo Card'
]

{ #category : 'accessing' }
RedoCard >> playIn: aGame alongWith: activeCards targetedAt: aTarget [

	aGame applyRedoTo: aTarget from: owner
]

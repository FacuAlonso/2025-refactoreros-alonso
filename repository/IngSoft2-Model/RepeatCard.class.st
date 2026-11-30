"
An instant card that reapplies the last effect used in the game to a selected ship
"
Class {
	#name : 'RepeatCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model-Card-Instantaneous',
	#package : 'IngSoft2-Model',
	#tag : 'Card-Instantaneous'
}

{ #category : 'instance creation' }
RepeatCard class >> ownedBy: aShip targetedTo: aTargetShip [

	^ self new 
]

{ #category : 'instance creation' }
RepeatCard class >> withoutOwner [

	^ self new 
]

{ #category : 'checking' }
RepeatCard >> checkIfPresent [
]

{ #category : 'initialization' }
RepeatCard >> initializeOwnedBy: aShip targetedTo: aTargetShip [
]

{ #category : 'testing' }
RepeatCard >> isPermanent [

	^ false
]

{ #category : 'accessing' }
RepeatCard >> name [

	^ 'Repeat Card'
]

{ #category : 'accessing' }
RepeatCard >> playIn: aGame alongWith: activeCards targetedAt: aTarget [

	aGame applyRepeatTo: aTarget.
	aGame updateLastPlayedCard: self
]

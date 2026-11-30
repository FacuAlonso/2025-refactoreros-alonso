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

{ #category : 'actions' }
RepeatCard >> playIn: aGame managedBy: aCardManager targetedAt: aTarget [

	aGame applyRepeatTo: aTarget.
	aCardManager updateLastPlayedCard: self
]

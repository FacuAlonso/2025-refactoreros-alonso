"
An instant card that adds one shield and increases the maximum shields of a selected ship by one.
"
Class {
	#name : 'DefendCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model-Card-Instantaneous',
	#package : 'IngSoft2-Model',
	#tag : 'Card-Instantaneous'
}

{ #category : 'instance creation' }
DefendCard class >> withoutOwner [

	^ self new
]

{ #category : 'checking' }
DefendCard >> checkIfPresent [
]

{ #category : 'initialization' }
DefendCard >> initializeOwnedBy: aShip targetedTo: aTargetShip [
]

{ #category : 'testing' }
DefendCard >> isPermanent [

	^ false
]

{ #category : 'accessing' }
DefendCard >> name [

	^ 'Defend Card'
]

{ #category : 'actions' }
DefendCard >> playIn: aGame alongWith: activeCards targetedAt: aTarget [

	aGame reinforceShipWithAShield: aTarget shipName.
	aGame updateLastPlayedCard: self
]

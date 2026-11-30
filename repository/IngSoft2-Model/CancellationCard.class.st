"
An instant card that removes an active permanent card from the game
"
Class {
	#name : 'CancellationCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model-Card-Instantaneous',
	#package : 'IngSoft2-Model',
	#tag : 'Card-Instantaneous'
}

{ #category : 'instance creation' }
CancellationCard class >> withoutOwner [

	^ self new 
]

{ #category : 'checking' }
CancellationCard >> checkIfPresent [
]

{ #category : 'initialization' }
CancellationCard >> initializeOwnedBy: aShip targetedTo: aTargetShip [
]

{ #category : 'testing' }
CancellationCard >> isPermanent [

	^ false
]

{ #category : 'accessing' }
CancellationCard >> name [

	^ 'Cancellation Card'
]

{ #category : 'actions' }
CancellationCard >> playIn: aGame managedBy: aCardManager targetedAt: aTarget [

	aCardManager cancel: aTarget.
	aCardManager updateLastPlayedCard: self
]

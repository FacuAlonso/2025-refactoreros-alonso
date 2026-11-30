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
CancellationCard class >> ownedBy: aShip targetedTo: aTargetShip [

	^ self new 
]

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

{ #category : 'accessing' }
CancellationCard >> playIn: aGame alongWith: activeCards targetedAt: aTarget [

	aGame applyCancellationTo: aTarget.
	aGame updateLastPlayedCard: self.
]

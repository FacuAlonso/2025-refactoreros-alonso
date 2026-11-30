"
A deck of cards for players to draw and discard during the game.
"
Class {
	#name : 'Deck',
	#superclass : 'Object',
	#instVars : [
		'cards'
	],
	#category : 'IngSoft2-Model-Deck',
	#package : 'IngSoft2-Model',
	#tag : 'Deck'
}

{ #category : 'instance creation' }
Deck class >> withCards: aCollectionOfCards [

	^ self new initializeWithCards: aCollectionOfCards
]

{ #category : 'instance creation' }
Deck class >> withNoCards [

	^ self new initializeWithNoCards
]

{ #category : 'adding' }
Deck >> addCard: aCard [

	self checkValidCard: aCard.
	cards add: aCard
]

{ #category : 'adding' }
Deck >> addCards: aCollectionOfCards [

	self checkValidCards: aCollectionOfCards.
	cards addAll: aCollectionOfCards
]

{ #category : 'validation' }
Deck >> checkValidCard: aCard [

	(#( name isPermanent playIn:alongWith:targetedAt: ) allSatisfy: [
		 :selector | aCard respondsTo: selector ]) ifFalse: [
		Error signal: 'Deck can only contain cards' ]
]

{ #category : 'validation' }
Deck >> checkValidCards: aCollectionOfCards [

	aCollectionOfCards isCollection ifFalse: [
		Error signal: 'Cards must be provided as a collection' ].
	aCollectionOfCards do: [ :aCard | self checkValidCard: aCard ]
]

{ #category : 'drawing' }
Deck >> draw [

	cards isEmpty ifTrue: [
		Error signal: 'There are no cards on the draw pile' ].

	^ cards removeFirst
]

{ #category : 'initialization' }
Deck >> initializeWithCards: aCollectionOfCards [

	self checkValidCards: aCollectionOfCards.
	cards := OrderedCollection withAll: aCollectionOfCards
]

{ #category : 'initialization' }
Deck >> initializeWithNoCards [

	cards := OrderedCollection new
]

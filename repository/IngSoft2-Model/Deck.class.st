"
A deck of cards for players to draw and discard during the game.
"
Class {
	#name : 'Deck',
	#superclass : 'Object',
	#instVars : [
		'cards',
		'discardedCards'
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

{ #category : 'actions' }
Deck >> addCard: aCard [

	self checkValidCard: aCard.
	cards add: aCard
]

{ #category : 'actions' }
Deck >> addCards: aCollectionOfCards [

	self checkValidCards: aCollectionOfCards.
	cards addAll: aCollectionOfCards
]

{ #category : 'validation' }
Deck >> checkValidCard: aCard [

	| cardClasses|
	
	cardClasses := { 
		SpeedCard.
		MercenaryCard.
		AccelerationCard.
		CancellationCard.
		RedoCard.
		RepeatCard. }.
		
	(cardClasses includes: aCard class) ifFalse: [ 
		Error signal: 'Deck can only contain cards']
]

{ #category : 'validation' }
Deck >> checkValidCards: aCollectionOfCards [

	aCollectionOfCards isCollection ifFalse: [
		Error signal: 'Cards must be provided as a collection' ].
	aCollectionOfCards do: [ :aCard | self checkValidCard: aCard ]
]

{ #category : 'actions' }
Deck >> discard: aCard [

	self checkValidCard: aCard.
	((cards anySatisfy: [ :each | each == aCard ]) or: [
		 discardedCards anySatisfy: [ :each | each == aCard ] ]) ifTrue: [
		Error signal: 'The card is already in the deck' ].
	discardedCards add: aCard
]

{ #category : 'actions' }
Deck >> draw [

	cards isEmpty ifTrue: [ self recycleDiscardedCards ].
	cards isEmpty ifTrue: [
		Error signal: 'There are no cards on the draw pile' ].

	^ cards removeFirst
]

{ #category : 'initialization' }
Deck >> initializeWithCards: aCollectionOfCards [

	self checkValidCards: aCollectionOfCards.
	cards := OrderedCollection withAll: aCollectionOfCards.
	discardedCards := OrderedCollection new
]

{ #category : 'initialization' }
Deck >> initializeWithNoCards [

	self initializeWithCards: #(  )
]

{ #category : 'actions' }
Deck >> recycleDiscardedCards [

	cards addAll: discardedCards shuffled.
	discardedCards removeAll
]

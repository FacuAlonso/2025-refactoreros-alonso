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

{ #category : 'actions' }
Deck class >> cardFrom: probabilities using: random [

	| randomNumber accumulatedProbability |
	randomNumber := random next.
	accumulatedProbability := 0.

	probabilities keysAndValuesDo: [ :cardClass :probability |
		accumulatedProbability := accumulatedProbability + probability.
		randomNumber < accumulatedProbability ifTrue: [ ^ cardClass new ] ].

	Error signal: 'Total card probability cannot exceed 1 '
]

{ #category : 'validation' }
Deck class >> checkValidCardCount: aCardCount [

	aCardCount isInteger ifFalse: [
		Error signal: 'Card count must be an integer' ].

	aCardCount < 0 ifTrue: [
		Error signal: 'Card count cannot be negative' ]
]

{ #category : 'validation' }
Deck class >> checkValidProbabilities: probabilities [

	| totalProbability |
	totalProbability := probabilities values sum.

	(probabilities values anySatisfy: [ :probability | probability < 0 ])
		ifTrue: [ Error signal: 'Card probabilities cannot be negative' ].

	totalProbability > 1 ifTrue: [
		Error signal: 'Total card probability cannot exceed 1' ].

	totalProbability < 1 ifTrue: [
		Error signal: 'Total card probability cannot be less than one' ]
]

{ #category : 'instance creation' }
Deck class >> withCardCount: aCardCount andProbabilities: probabilities [

	| generatedCards random |
	self checkValidCardCount: aCardCount.
	self checkValidProbabilities: probabilities.

	generatedCards := OrderedCollection new.
	random := Random new.

	aCardCount timesRepeat: [
		generatedCards add: (self cardFrom: probabilities using: random) ].

	^ self withCards: generatedCards
]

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

	| cardClasses |
	cardClasses := {
		               SpeedCard.
		               MercenaryCard.
		               AccelerationCard.
		               CancellationCard.
		               RedoCard.
		               RepeatCard }.

	(cardClasses includes: aCard class) ifFalse: [
		Error signal: 'Deck can only contain cards' ]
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

{ #category : 'accessing' }
Deck >> numberOfRemainingCards [

	^ cards size
]

{ #category : 'actions' }
Deck >> recycleDiscardedCards [

	cards addAll: discardedCards shuffled.
	discardedCards removeAll
]

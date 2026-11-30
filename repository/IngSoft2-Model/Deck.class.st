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
Deck class >> cardFrom: probabilities using: aRandomGenerator [

	| randomNumber accumulatedProbability |
	randomNumber := aRandomGenerator next * probabilities values sum.
	accumulatedProbability := 0.

	probabilities keysAndValuesDo: [ :aCardClass :probability |
		accumulatedProbability := accumulatedProbability + probability.
		randomNumber < accumulatedProbability ifTrue: [ ^ aCardClass new ] ].

	Error signal: 'No card matches the random selection'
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

	| totalProbability tolerance |
	totalProbability := probabilities values sum.
	tolerance := 0.000000001.

	(probabilities values anySatisfy: [ :probability | probability < 0 ])
		ifTrue: [ Error signal: 'Card probabilities cannot be negative' ].

	totalProbability - 1 > tolerance ifTrue: [
		Error signal: 'Total card probability cannot exceed 1' ].

	1 - totalProbability > tolerance ifTrue: [
		Error signal: 'Total card probability cannot be less than one' ]
]

{ #category : 'instance creation' }
Deck class >> withCardCount: aCardCount andEqualProbabilitiesFor: cardClasses [

	| probabilities |
	probabilities := Dictionary new.
	cardClasses do: [ :aCardClass |
		probabilities at: aCardClass put: 1 / cardClasses size ].

	^ self withCardCount: aCardCount andProbabilities: probabilities
]

{ #category : 'instance creation' }
Deck class >> withCardCount: aCardCount andProbabilities: probabilities [

	| generatedCards aRandomGenerator |
	self checkValidCardCount: aCardCount.
	self checkValidProbabilities: probabilities.

	generatedCards := OrderedCollection new.
	aRandomGenerator := Random new.

	aCardCount timesRepeat: [
		generatedCards add: (self cardFrom: probabilities using: aRandomGenerator) ].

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
	self checkCardIsNotInDeck: aCard.
	cards add: aCard
]

{ #category : 'actions' }
Deck >> addCards: aCollectionOfCards [

	self checkValidCards: aCollectionOfCards.
	aCollectionOfCards do: [ :aCard | self checkCardIsNotInDeck: aCard ].
	cards addAll: aCollectionOfCards
]

{ #category : 'testing' }
Deck >> canDraw [

	^ cards isNotEmpty or: [ discardedCards isNotEmpty ]
]

{ #category : 'validation' }
Deck >> checkCardIsNotInDeck: aCard [

	((cards anySatisfy: [ :anotherCard | anotherCard == aCard ]) or: [
		 discardedCards anySatisfy: [ :anotherCard | anotherCard == aCard ] ])
		ifTrue: [ Error signal: 'The card is already in the deck' ]
]

{ #category : 'validation' }
Deck >> checkValidCard: aCard [

	(aCard isKindOf: Card) ifFalse: [
		Error signal: 'Deck can only contain cards' ].
	aCard checkCanBeInDeck
]

{ #category : 'validation' }
Deck >> checkValidCards: aCollectionOfCards [

	| checkedCards |
	aCollectionOfCards isCollection ifFalse: [
		Error signal: 'Cards must be provided as a collection' ].
	checkedCards := OrderedCollection new.
	aCollectionOfCards do: [ :aCard |
		self checkValidCard: aCard.
		(checkedCards anySatisfy: [ :anotherCard | anotherCard == aCard ])
			ifTrue: [
			Error signal: 'The same card cannot appear twice in the deck' ].
		checkedCards add: aCard ]
]

{ #category : 'actions' }
Deck >> discard: aCard [

	self checkValidCard: aCard.
	self checkCardIsNotInDeck: aCard.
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

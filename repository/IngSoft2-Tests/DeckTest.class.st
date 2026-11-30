Class {
	#name : 'DeckTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests-gameTest',
	#package : 'IngSoft2-Tests',
	#tag : 'gameTest'
}

{ #category : 'asserting' }
DeckTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [ :error |
		self assert: error messageText equals: errorMessage ]
]

{ #category : 'tests' }
DeckTest >> testD01WhenADeckIsCreatedWithACardAndDrawingItReturnsTheSameOneThenValid [

	| aCard aDeck aDrawnCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.
	aDrawnCard := aDeck draw.

	self assert: aDrawnCard identicalTo: aCard
]

{ #category : 'tests' }
DeckTest >> testD02WhenACardIsDrawnFromAnEmptyDeckThenFails [

	| aDeck |
	aDeck := Deck withNoCards.

	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD03WhenACardIsAddedToAnEmptyDeckAndItCanBeDrawnThenValid [

	| aCard aDeck |
	aCard := SpeedCard new.
	aDeck := Deck withNoCards.

	aDeck addCard: aCard.

	self assert: aDeck draw identicalTo: aCard.
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD04WhenCardsAreAddedToADeckAndTheyAreDrawnAfterTheExistingCardsThenValid [

	| aDeck firstCard secondCard thirdCard |
	firstCard := SpeedCard new.
	secondCard := AccelerationCard new.
	thirdCard := RepeatCard new.
	aDeck := Deck withCards: { firstCard }.

	aDeck addCards: {
			secondCard.
			thirdCard }.

	self assert: aDeck draw identicalTo: firstCard.
	self assert: aDeck draw identicalTo: secondCard.
	self assert: aDeck draw identicalTo: thirdCard.
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD05WhenADeckIsCreatedWithoutACollectionThenFails [

	{
		nil.
		42.
		Collection.
		SpeedCard new } do: [ :invalidArgument |
		self
			should: [ Deck withCards: invalidArgument ]
			raise: Error
			withMessageText: 'Cards must be provided as a collection' ]
]

{ #category : 'tests' }
DeckTest >> testD06WhenADeckIsCreatedWithACollectionContainingAnInvalidCardThenFails [

	self
		should: [
			Deck withCards: {
					SpeedCard new.
					42 } ]
		raise: Error
		withMessageText: 'Deck can only contain cards'
]

{ #category : 'tests' }
DeckTest >> testD07WhenAnInvalidCardIsAddedToADeckThenFails [

	| aDeck aCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.

	self
		should: [ aDeck addCard: 42 ]
		raise: Error
		withMessageText: 'Deck can only contain cards'.

	self assert: aDeck draw identicalTo: aCard.
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD08WhenACollectionWithAnInvalidCardIsAddedToADeckThenFails [

	| aDeck aCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.

	self
		should: [
			aDeck addCards: {
					AccelerationCard new.
					42 } ]
		raise: Error
		withMessageText: 'Deck can only contain cards'.

	self assert: aDeck draw identicalTo: aCard.
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD09WhenCardsAreAddedToADeckWithoutACollectionThenFails [

	| aDeck aCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.

	self
		should: [ aDeck addCards: nil ]
		raise: Error
		withMessageText: 'Cards must be provided as a collection'.

	self assert: aDeck draw identicalTo: aCard.
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD10WhenACardIsDrawnFromADeckCreatedWithAnEmptyCollectionThenFails [

	| aDeck |
	aDeck := Deck withCards: #(  ).

	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD11WhenTheCollectionUsedToCreateADeckChangesAndTheDeckIsUnchangedThenValid [

	| aDeck aCard initialCards |
	aCard := SpeedCard new.
	initialCards := OrderedCollection with: aCard.
	aDeck := Deck withCards: initialCards.

	initialCards add: AccelerationCard new.

	self assert: aDeck draw identicalTo: aCard.
	self assert: initialCards size equals: 2.
	self assert: initialCards first identicalTo: aCard.
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD12WhenADrawnCardIsDiscardedIntoADeckAndTheSameCardCanBeDrawnAgainThenValid [

	| aDeck aCard drawnCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.
	drawnCard := aDeck draw.

	aDeck discard: drawnCard.

	self assert: aDeck draw identicalTo: aCard.
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD13WhenACardIsDiscardedIntoADeckAndAvailableCardsAreDrawnBeforeRecyclingThenValid [

	| aDeck firstCard secondCard thirdCard |
	firstCard := SpeedCard new.
	secondCard := AccelerationCard new.
	thirdCard := RepeatCard new.
	aDeck := Deck withCards: {
			         firstCard.
			         secondCard }.
	aDeck draw.

	aDeck discard: firstCard.
	aDeck addCard: thirdCard.

	self assert: aDeck draw identicalTo: secondCard.
	self assert: aDeck draw identicalTo: thirdCard.
	self assert: aDeck draw identicalTo: firstCard.
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD14WhenADeckRecyclesItsDiscardedCardsAndPreservesTheirIdentityAndQuantityThenValid [

	| aDeck firstCard secondCard recycledCards |
	firstCard := SpeedCard new.
	secondCard := SpeedCard new.
	aDeck := Deck withCards: {
			         firstCard.
			         secondCard }.
	aDeck draw.
	aDeck draw.
	aDeck discard: firstCard.
	aDeck discard: secondCard.

	recycledCards := {
		                 aDeck draw.
		                 aDeck draw }.

	self assert:
		(recycledCards anySatisfy: [ :aCard | aCard == firstCard ]).
	self assert:
		(recycledCards anySatisfy: [ :aCard | aCard == secondCard ]).
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD15WhenAnEmptyDeckReceivesADiscardedCardAndDrawingBecomesPossibleThenValid [

	| aDeck aCard |
	aDeck := Deck withNoCards.
	aCard := RepeatCard new.
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'.

	aDeck discard: aCard.

	self assert: aDeck draw identicalTo: aCard.
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD16WhenAnInvalidCardIsDiscardedIntoADeckThenFails [

	| aDeck aCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.

	self
		should: [ aDeck discard: 42 ]
		raise: Error
		withMessageText: 'Deck can only contain cards'.

	self assert: aDeck draw identicalTo: aCard.
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD17WhenACardStillAvailableInADeckIsDiscardedThenFails [

	| aDeck aCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.

	self
		should: [ aDeck discard: aCard ]
		raise: Error
		withMessageText: 'The card is already in the deck'.

	self assert: aDeck draw identicalTo: aCard.
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD18WhenTheSameCardIsDiscardedTwiceIntoADeckThenFails [

	| aDeck aCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.
	aDeck draw.
	aDeck discard: aCard.

	self
		should: [ aDeck discard: aCard ]
		raise: Error
		withMessageText: 'The card is already in the deck'.

	self assert: aDeck draw identicalTo: aCard.
	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

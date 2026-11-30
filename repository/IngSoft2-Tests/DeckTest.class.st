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

	self assert: aDeck draw identicalTo: aCard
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
	self assert: aDeck draw identicalTo: thirdCard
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
		withMessageText: 'Deck can only contain cards'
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
		withMessageText: 'Deck can only contain cards'
]

{ #category : 'tests' }
DeckTest >> testD09WhenCardsAreAddedToADeckWithoutACollectionThenFails [

	| aDeck aCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.

	self
		should: [ aDeck addCards: nil ]
		raise: Error
		withMessageText: 'Cards must be provided as a collection'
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

	self assert: aDeck draw identicalTo: aCard
]

{ #category : 'tests' }
DeckTest >> testD12WhenADrawnCardIsDiscardedIntoADeckAndTheSameCardCanBeDrawnAgainThenValid [

	| aDeck aCard drawnCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.
	drawnCard := aDeck draw.

	aDeck discard: drawnCard.

	self assert: aDeck draw identicalTo: aCard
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
	self assert: aDeck draw identicalTo: firstCard
]

{ #category : 'tests' }
DeckTest >> testD14WhenADeckRecyclesItsDiscardedCardsAndTheyRemainTheSameCardsThenValid [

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
		(recycledCards anySatisfy: [ :aCard | aCard == secondCard ])
]

{ #category : 'tests' }
DeckTest >> testD15WhenAnEmptyDeckReceivesADiscardedCardAndDrawingBecomesPossibleThenValid [

	| aDeck aCard |
	aDeck := Deck withNoCards.
	aCard := RepeatCard new.

	aDeck discard: aCard.

	self assert: aDeck draw identicalTo: aCard
]

{ #category : 'tests' }
DeckTest >> testD16WhenAnInvalidCardIsDiscardedIntoADeckThenFails [

	| aDeck aCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.

	self
		should: [ aDeck discard: 42 ]
		raise: Error
		withMessageText: 'Deck can only contain cards'
]

{ #category : 'tests' }
DeckTest >> testD17WhenACardStillAvailableInADeckIsDiscardedThenFails [

	| aDeck aCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.

	self
		should: [ aDeck discard: aCard ]
		raise: Error
		withMessageText: 'The card is already in the deck'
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
		withMessageText: 'The card is already in the deck'
]

{ #category : 'tests' }
DeckTest >> testD19WhenADeckRecyclesDiscardedCardsAndShufflesThemThenValid [

	| orderChanged amountOfCards numberOfShuffles |
	orderChanged := false.
	amountOfCards := 10.
	numberOfShuffles := 100.

	numberOfShuffles timesRepeat: [
		| aDeck initialCards recycledCards |
		initialCards := (1 to: amountOfCards) collect: [ :index |
			                SpeedCard new ].

		aDeck := Deck withCards: initialCards.
		amountOfCards timesRepeat: [ aDeck discard: aDeck draw ].
		recycledCards := (1 to: amountOfCards) collect: [ :index |
			                 aDeck draw ].
		orderChanged := orderChanged or: [
			                (1 to: amountOfCards) anySatisfy: [ :index |
				                (initialCards at: index)
				                ~~ (recycledCards at: index) ] ] ].

	self assert: orderChanged
]

{ #category : 'tests' }
DeckTest >> testD20WhenACardIsDrawnFromADeckAfterAllRecycledCardsHaveBeenDrawnThenFails [

	| aDeck |
	aDeck := Deck withCards: {
			         SpeedCard new.
			         AccelerationCard new }.

	2 timesRepeat: [ aDeck discard: aDeck draw ].

	aDeck draw.
	aDeck draw.

	self
		should: [ aDeck draw ]
		raise: Error
		withMessageText: 'There are no cards on the draw pile'
]

{ #category : 'tests' }
DeckTest >> testD21WhenADeckIsCreatedWithAFixedCardCountAndOccurrenceProbabilitiesThenValid [

	| aDeck probabilites |
	probabilites := Dictionary new.
	probabilites at: SpeedCard put: 1.

	aDeck := Deck withCardCount: 10 andProbabilities: probabilites.

	self assert: aDeck numberOfRemainingCards equals: 10
]

{ #category : 'tests' }
DeckTest >> testD22WhenADeckIsCreatedWithOnlyOneCardTypeHavingProbabilityOfOneThenValid [

	| aDeck probabilities drawnCards |
	probabilities := Dictionary new.
	probabilities at: SpeedCard put: 0.
	probabilities at: AccelerationCard put: 1.

	aDeck := Deck withCardCount: 10 andProbabilities: probabilities.

	drawnCards := (1 to: 10) collect: [ :index | aDeck draw ].

	self assert:
		(drawnCards allSatisfy: [ :aCard | aCard class = AccelerationCard ])
]

{ #category : 'tests' }
DeckTest >> testD23WhenADeckIsCreatedWithTotalOccurrenceProbabilityGreaterThanOneThenFails [

	| probabilities |
	probabilities := Dictionary new.
	probabilities at: SpeedCard put: 0.8.
	probabilities at: AccelerationCard put: 0.4.

	self
		should: [ Deck withCardCount: 10 andProbabilities: probabilities ]
		raise: Error
		withMessageText: 'Total card probability cannot exceed 1'
]

{ #category : 'tests' }
DeckTest >> testD24WhenADeckIsCreatedWithTotalOccurrenceProbabilityLessThanOneThenFails [

	| probabilities |
	probabilities := Dictionary new.
	probabilities at: SpeedCard put: 0.3.
	probabilities at: AccelerationCard put: 0.4.

	self
		should: [ Deck withCardCount: 10 andProbabilities: probabilities ]
		raise: Error
		withMessageText: 'Total card probability cannot be less than one'
]

{ #category : 'tests' }
DeckTest >> testD25WhenADeckIsCreatedWithANegativeOccurrenceProbabilityThenFails [

	| probabilities |
	probabilities := Dictionary new.
	probabilities at: SpeedCard put: -0.2.
	probabilities at: AccelerationCard put: 1.2.

	self
		should: [ Deck withCardCount: 10 andProbabilities: probabilities ]
		raise: Error
		withMessageText: 'Card probabilities cannot be negative'
]

{ #category : 'tests' }
DeckTest >> testD26WhenADeckIsCreatedWithANegativeCardCountThenFails [

	| probabilities |
	probabilities := Dictionary new.
	probabilities at: SpeedCard put: 1.

	self
		should: [ Deck withCardCount: -1 andProbabilities: probabilities ]
		raise: Error
		withMessageText: 'Card count cannot be negative'
]

{ #category : 'tests' }
DeckTest >> testD27WhenADeckIsCreatedWithANonIntegerCardCountThenFails [

	| probabilities |
	probabilities := Dictionary new.
	probabilities at: SpeedCard put: 1.

	self
		should: [ Deck withCardCount: 2.5 andProbabilities: probabilities ]
		raise: Error
		withMessageText: 'Card count must be an integer'
]

{ #category : 'tests' }
DeckTest >> testD28WhenADeckIsCreatedWithACardSubclassThenValid [

	| aDeck aCard |
	aCard := DummyCard new.
	aDeck := Deck withCards: { aCard }.

	self assert: aDeck draw identicalTo: aCard
]

{ #category : 'tests' }
DeckTest >> testD29WhenADeckIsCreatedWithANullCardThenFails [

	self
		should: [ Deck withCards: { NullCard new } ]
		raise: Error
		withMessageText: 'Deck can only contain cards'
]

{ #category : 'tests' }
DeckTest >> testD30WhenADeckIsCreatedWithEqualOccurrenceProbabilitiesThenValid [

	| aDeck |
	aDeck := Deck withCardCount: 12 andEqualProbabilitiesFor: {
			         SpeedCard.
			         AccelerationCard.
			         MercenaryCard.
			         CancellationCard.
			         RepeatCard.
			         RedoCard }.

	self assert: aDeck numberOfRemainingCards equals: 12
]

{ #category : 'tests' }
DeckTest >> testD31WhenADeckIsCreatedWithTheSameCardInstanceTwiceThenFails [

	| aCard |
	aCard := SpeedCard new.

	self
		should: [
			Deck withCards: {
					aCard.
					aCard } ]
		raise: Error
		withMessageText: 'The same card cannot appear twice in the deck'
]

{ #category : 'tests' }
DeckTest >> testD32WhenACardAlreadyAvailableInADeckIsAddedAgainThenFails [

	| aDeck aCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.

	self
		should: [ aDeck addCard: aCard ]
		raise: Error
		withMessageText: 'The card is already in the deck'
]

{ #category : 'tests' }
DeckTest >> testD33WhenACollectionContainsACardAlreadyAvailableInTheDeckThenFails [

	| aDeck aCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.

	self
		should: [
			aDeck addCards: {
					AccelerationCard new.
					aCard } ]
		raise: Error
		withMessageText: 'The card is already in the deck'
]

{ #category : 'tests' }
DeckTest >> testD34WhenACardAlreadyDiscardedInADeckIsAddedAgainThenFails [

	| aDeck aCard |
	aCard := SpeedCard new.
	aDeck := Deck withCards: { aCard }.
	aDeck discard: aDeck draw.

	self
		should: [ aDeck addCard: aCard ]
		raise: Error
		withMessageText: 'The card is already in the deck'
]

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
DeckTest >> testD06WhenADeckIsCreatedWithAnObjectThatIsNotACardThenFails [

	self
		should: [
			Deck withCards: {
					SpeedCard new.
					42 } ]
		raise: Error
		withMessageText: 'Deck can only contain cards'
]

{ #category : 'tests' }
DeckTest >> testD07WhenAnInvalidCardIsAddedToADeckAndTheDeckIsUnchangedThenFails [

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
DeckTest >> testD08WhenACollectionWithAnInvalidCardIsAddedToADeckAndNoCardsAreAddedThenFails [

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
DeckTest >> testD09WhenCardsAreAddedToADeckWithoutACollectionAndTheDeckIsUnchangedThenFails [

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
DeckTest >> testD10WhenDrawingFromADeckCreatedWithAnEmptyCollectionThenFails [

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

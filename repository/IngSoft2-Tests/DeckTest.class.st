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
			self assert: (error messageText) equals: errorMessage ]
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

	self should: [ aDeck draw ] raise: Error withMessageText: 'There are no cards on the draw pile'
]

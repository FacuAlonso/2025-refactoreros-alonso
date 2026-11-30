"
Represents the absence of a played card. Cannot belong to a deck.
"
Class {
	#name : 'NullCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model-Card-Instantaneous',
	#package : 'IngSoft2-Model',
	#tag : 'Card-Instantaneous'
}

{ #category : 'validation' }
NullCard >> checkCanBeInDeck [

	Error signal: 'Deck can only contain cards'
]

{ #category : 'checking' }
NullCard >> checkIfPresent [
	Error signal: 'No card has been played yet'
]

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

{ #category : 'drawing' }
Deck >> draw [
	
	cards isEmpty ifTrue: [ Error signal: 'There are no cards on the draw pile' ].

	^ cards removeFirst 
]

{ #category : 'initialization' }
Deck >> initializeWithCards: aCollectionOfCards [

	cards := aCollectionOfCards asOrderedCollection
]

{ #category : 'initialization' }
Deck >> initializeWithNoCards [

	cards := OrderedCollection new
]

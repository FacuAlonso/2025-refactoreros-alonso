"
An individual battle roll including the ship's active card bonuses.
"
Class {
	#name : 'BattleRoll',
	#superclass : 'Object',
	#instVars : [
		'activeCards'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'instance creation' }
BattleRoll class >> withActiveCards: activeCards [

	^ self new initializeWithActiveCards: activeCards
]

{ #category : 'initialization' }
BattleRoll >> initializeWithActiveCards: aListOfActiveCards [

	activeCards := aListOfActiveCards
]

{ #category : 'actions' }
BattleRoll >> rollFor: aShip on: aBoard [

	^ aBoard rollDiceFor: aShip with: activeCards
]

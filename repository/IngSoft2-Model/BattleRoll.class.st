"
An individual battle roll including the ship's active card bonuses.
"
Class {
	#name : 'BattleRoll',
	#superclass : 'Object',
	#instVars : [
		'cardManager'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'instance creation' }
BattleRoll class >> withCardsManagedBy: aCardManager [

	^ self new initializeWithCardsManagedBy: aCardManager
]

{ #category : 'initialization' }
BattleRoll >> initializeWithCardsManagedBy: aCardManager [

	cardManager := aCardManager
]

{ #category : 'actions' }
BattleRoll >> rollFor: aShip on: aBoard [

	^ aBoard rollDiceFor: aShip with: cardManager
]

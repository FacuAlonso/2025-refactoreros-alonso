"
Doubles a battle roll result.
"
Class {
	#name : 'DoubledBattleRoll',
	#superclass : 'Object',
	#instVars : [
		'battleRoll'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'instance creation' }
DoubledBattleRoll class >> wrapping: aBattleRoll [

	^ self new initializeWrapping: aBattleRoll
]

{ #category : 'initialization' }
DoubledBattleRoll >> initializeWrapping: aBattleRoll [

	battleRoll := aBattleRoll
]

{ #category : 'actions' }
DoubledBattleRoll >> rollFor: aShip on: aBoard [

	^ (battleRoll rollFor: aShip on: aBoard) * 2
]

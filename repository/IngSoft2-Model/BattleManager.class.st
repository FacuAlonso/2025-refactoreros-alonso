"
Resolves battles and consumes the participating ships pending DoubleCard effects.
"
Class {
	#name : 'BattleManager',
	#superclass : 'Object',
	#instVars : [
		'battleRoll',
		'pendingRolls'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'instance creation' }
BattleManager class >> withCardsManagedBy: aCardManager [

	^ self new initializeWithCardsManagedBy: aCardManager
]

{ #category : 'actions' }
BattleManager >> battle: aShipWithMercenaries with: anotherShipWithMercenaries on: aBoard [

	| rollA rollB aLoserShip |
	rollA := self rollDiceForGroup: aShipWithMercenaries on: aBoard.
	rollB := self rollDiceForGroup: anotherShipWithMercenaries on: aBoard.

	[ rollA = rollB ] whileTrue: [
		rollA := self rollDiceForGroup: aShipWithMercenaries on: aBoard.
		rollB := self
			         rollDiceForGroup: anotherShipWithMercenaries
			         on: aBoard ].

	aShipWithMercenaries do: [ :aShip |
		pendingRolls removeKey: aShip ifAbsent: [  ] ].
	anotherShipWithMercenaries do: [ :aShip |
		pendingRolls removeKey: aShip ifAbsent: [  ] ].

	aLoserShip := rollA > rollB
		              ifTrue: [ anotherShipWithMercenaries first ]
		              ifFalse: [ aShipWithMercenaries first ].

	^ aLoserShip
]

{ #category : 'actions' }
BattleManager >> doubleNextBattleRollOf: aShip [

	| aBattleRoll |
	aBattleRoll := pendingRolls at: aShip ifAbsent: [ battleRoll ].
	pendingRolls at: aShip put: (DoubledBattleRoll wrapping: aBattleRoll)
]

{ #category : 'initialization' }
BattleManager >> initializeWithCardsManagedBy: aCardManager [

	battleRoll := BattleRoll withCardsManagedBy: aCardManager.
	pendingRolls := Dictionary new
]

{ #category : 'actions' }
BattleManager >> rollDiceForGroup: aShipGroup on: aBoard [

	| total aBattleRoll |
	total := 0.
	aShipGroup do: [ :aShip |
		aBattleRoll := pendingRolls at: aShip ifAbsent: [ battleRoll ].
		total := total + (aBattleRoll rollFor: aShip on: aBoard) ].
	^ total
]

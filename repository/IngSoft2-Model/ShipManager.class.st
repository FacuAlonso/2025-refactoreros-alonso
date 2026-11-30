"
A Game collaborator that handles ship movements, encounters, battle penalties and square effects.
"
Class {
	#name : 'ShipManager',
	#superclass : 'Object',
	#instVars : [
		'shipTurnSkips',
		'gameShips',
		'cardManager',
		'deck',
		'battleManager'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'initialization' }
ShipManager class >> withShips: aShipList andCardsManagedBy: aCardManager drawingFrom: aDeck [

	^ self new
		  initializeWithShips: aShipList
		  andCardsManagedBy: aCardManager
		  drawingFrom: aDeck
]

{ #category : 'actions' }
ShipManager >> applyBattlePenaltiesTo: aShip [

	| shipWithMercenaries |
	shipWithMercenaries := self getMercenariesOf: aShip.
	shipWithMercenaries do: [ :aLosingShip | aLosingShip breakAShield ].
	aShip goToFirstSquare.
	aShip hasShields ifFalse: [ shipTurnSkips at: aShip put: 2 ]
]

{ #category : 'checking' }
ShipManager >> checkBattles: aShip on: aBoard [

	| otherShips aLoserShip aShipWithMercenaries anotherShipWithMercenaries |
	aShipWithMercenaries := self getMercenariesOf: aShip.

	otherShips := gameShips reject: [ :aCandidateShip |
		              aShipWithMercenaries includes: aCandidateShip ].

	otherShips do: [ :anotherShip |
		anotherShipWithMercenaries := self getMercenariesOf: anotherShip.
		(self
			 checkIfShouldFight: aShip
			 withGroup: anotherShipWithMercenaries) ifTrue: [
			aLoserShip := battleManager
				              battle: aShipWithMercenaries
				              with: anotherShipWithMercenaries
				              on: aBoard.
			self applyBattlePenaltiesTo: aLoserShip ] ]
]

{ #category : 'checking' }
ShipManager >> checkIfShouldFight: aShip withGroup: anotherShipWithMercenaries [

	^ (anotherShipWithMercenaries first isAtTheSameSquareAs: aShip) and:
		  (anotherShipWithMercenaries includes: aShip) not
]

{ #category : 'actions' }
ShipManager >> consumeTurnSkip: aShip [

	| currentTurnSkips |
	currentTurnSkips := shipTurnSkips at: aShip.
	currentTurnSkips = 1 ifTrue: [ aShip rechargeShields ].
	shipTurnSkips at: aShip put: currentTurnSkips - 1
]

{ #category : 'actions' }
ShipManager >> doubleNextBattleRollOf: aShip [

	battleManager doubleNextBattleRollOf: aShip
]

{ #category : 'actions' }
ShipManager >> drawCardFor: aShip [

	deck canDraw ifTrue: [ aShip drawCard: deck draw ]
]

{ #category : 'accessing' }
ShipManager >> getMercenariesOf: aShip [

	^ cardManager mercenariesOf: aShip
]

{ #category : 'checking' }
ShipManager >> hasTurnSkips: aShip [

	^ (shipTurnSkips at: aShip) > 0
]

{ #category : 'initialization' }
ShipManager >> initializeWithShips: aSetOfShips andCardsManagedBy: aCardManager drawingFrom: aDeck [

	gameShips := aSetOfShips copy.
	deck := aDeck.
	battleManager := BattleManager withCardsManagedBy: aCardManager.
	cardManager := aCardManager.
	shipTurnSkips := Dictionary new.
	gameShips do: [ :aShip | shipTurnSkips at: aShip put: 0 ]
]

{ #category : 'actions' }
ShipManager >> landShip: aShip atSquare: nextSquare on: aBoard [

	nextSquare
		applyEffectTo: gameShips
		forShip: aShip
		on: aBoard
		managedBy: self
]

{ #category : 'actions' }
ShipManager >> moveShip: aShip to: diceResult [

	aShip moveForwardBy: diceResult
]

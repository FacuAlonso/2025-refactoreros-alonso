"
A Game collaborator that handles ship movements, encounters, battle penalties and square effects.
"
Class {
	#name : 'ShipManager',
	#superclass : 'Object',
	#instVars : [
		'shipTurnSkips',
		'gameShips',
		'activeCards',
		'deck',
		'battleManager'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'initialization' }
ShipManager class >> withShips: aShipList andActiveCards: anActiveCardsList drawingFrom: aDeck [

	^ self new
		  initializeWithShips: aShipList
		  andActiveCards: anActiveCardsList
		  drawingFrom: aDeck
]

{ #category : 'checking' }
ShipManager >> checkBattles: aShip on: aBoard [

	| otherShips aLoserShip aShipWithMercenaries anotherShipWithMercenaries loserShipWithMercenaries |
	aShipWithMercenaries := self getMercenariesOf: aShip.

	otherShips := gameShips reject: [ :aCandidateShip |
		              aShipWithMercenaries includes: aCandidateShip ].

	otherShips do: [ :anotherShip |
		(self checkIfShouldFight: aShip with: anotherShip) ifTrue: [
			anotherShipWithMercenaries := self getMercenariesOf: anotherShip.
			aLoserShip := battleManager
				              battle: aShipWithMercenaries
				              with: anotherShipWithMercenaries
				              on: aBoard.
			loserShipWithMercenaries := self getMercenariesOf: aLoserShip.
			loserShipWithMercenaries do: [ :aLosingShip |
				aLosingShip breakAShield ].
			aLoserShip goToFirstSquare.
			aLoserShip hasShields ifFalse: [
				shipTurnSkips at: aLoserShip put: 2 ] ] ]
]

{ #category : 'checking' }
ShipManager >> checkIfShouldFight: aShip with: anotherShip [

	| anotherShipWithMercenaries |
	anotherShipWithMercenaries := self getMercenariesOf: anotherShip.
	^ (anotherShip isAtTheSameSquareAs: aShip) and:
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

	| shipWithMercenaries |
	shipWithMercenaries := OrderedCollection new.
	shipWithMercenaries add: aShip.
	activeCards do: [ :aCard |
		aCard applyMercenaryEffectFor: aShip in: shipWithMercenaries ].

	^ shipWithMercenaries
]

{ #category : 'checking' }
ShipManager >> hasTurnSkips: aShip [

	^ (shipTurnSkips at: aShip) > 0
]

{ #category : 'initialization' }
ShipManager >> initializeWithShips: aSetOfShips andActiveCards: aListOfActiveCards drawingFrom: aDeck [

	gameShips := aSetOfShips copy.
	deck := aDeck.
	battleManager := BattleManager withActiveCards: aListOfActiveCards.
	activeCards := aListOfActiveCards.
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

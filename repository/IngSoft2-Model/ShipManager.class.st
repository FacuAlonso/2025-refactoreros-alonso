"
A Game collaborator that handles all Ship movements, battles and Square effect applications.
"
Class {
	#name : 'ShipManager',
	#superclass : 'Object',
	#instVars : [
		'shipTurnSkips',
		'gameShips',
		'activeCards',
		'deck'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'initialization' }
ShipManager class >> withShips: aShipList andActiveCards: aActiveCardsList drawingFrom: aDeck [

	^ self new
		  initializeWithShips: aShipList
		  andActiveCards: aActiveCardsList
		  drawingFrom: aDeck
]

{ #category : 'actions' }
ShipManager >> battle: aShipWithMercenaries with: anotherShipWithMercenaries on: aBoard [

	| rollA rollB loserShip |
	rollA := self rollDiceForGroup: aShipWithMercenaries on: aBoard.
	rollB := self rollDiceForGroup: anotherShipWithMercenaries on: aBoard.

	[ rollA = rollB ] whileTrue: [
		rollA := self rollDiceForGroup: aShipWithMercenaries on: aBoard.
		rollB := self
			         rollDiceForGroup: anotherShipWithMercenaries
			         on: aBoard ].
		
	loserShip := rollA > rollB
		             ifTrue: [ anotherShipWithMercenaries first ]
		             ifFalse: [ aShipWithMercenaries first ].

	^ loserShip
]

{ #category : 'checking' }
ShipManager >> checkBattles: aShip on: aBoard [

	| otherShips loserShip aShipWithMercenaries anotherShipWithMercenaries loserShipWithMercenaries |
	aShipWithMercenaries := self getMercenariesOf: aShip.

	otherShips := gameShips reject: [ :ship | aShipWithMercenaries includes: ship ].

	otherShips do: [ :anotherShip |
		(self checkIfShouldFight: aShip with: anotherShip ) ifTrue: [
			anotherShipWithMercenaries := self getMercenariesOf: anotherShip.
			loserShip := self battle: aShipWithMercenaries with: anotherShipWithMercenaries on: aBoard.
			loserShipWithMercenaries := self getMercenariesOf: loserShip.
			loserShipWithMercenaries do: [ :ship | ship breakAShield ].
			loserShip goToFirstSquare.
			loserShip hasShields ifFalse: [ shipTurnSkips at: loserShip put: 2 ] ] ]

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

{ #category : 'actions' }
ShipManager >> rollDiceForGroup: aShipGroup on: aBoard [

	| total |
	total := 0.
	
	aShipGroup do: [ :aShip |
		total := total + (aBoard rollDiceFor: aShip with: activeCards )].
	
	^ total 
		
]

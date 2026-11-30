"
A spaceship game.
"
Class {
	#name : 'Game',
	#superclass : 'Object',
	#instVars : [
		'lapsGoal',
		'shipManager',
		'ships',
		'board',
		'activeCards',
		'lastCardPlayed',
		'nextSquare',
		'deck',
		'replayedEffects'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'validation' }
Game class >> checkValidDeck: aDeck forShips: shipNames [

	aDeck numberOfRemainingCards < (shipNames size * 2) ifTrue: [
		Error signal:
			'The deck does not have enough cards for the game to start (At least two cards per ship are required)' ]
]

{ #category : 'validation' }
Game class >> checkValidLapCount: aNumberOfLaps [

	aNumberOfLaps >= 1 ifFalse: [
		Error signal: 'Lap count must be equal or higher than 1' ]
]

{ #category : 'validation' }
Game class >> checkValidShipNames: shipNames [

	| duplicatedNames |
	shipNames isNotEmpty ifFalse: [
		Error signal: 'At least one ship is required' ].

	duplicatedNames := shipNames copy asSet select: [ :aName |
		                   (shipNames occurrencesOf: aName) > 1 ].

	duplicatedNames ifNotEmpty: [
		Error signal:
			duplicatedNames asCommaStringAnd , ' listed more than once' ]
]

{ #category : 'initialization' }
Game class >> createShipsNamed: shipNames on: squareCount drawingFrom: aDeck [

	| ships cards |
	ships := OrderedCollection new.

	1 to: shipNames size do: [ :i |
		cards := OrderedCollection new.
		cards add: aDeck draw.
		cards add: aDeck draw.

		ships add: (Ship
				 for: (shipNames at: i)
				 startingAt: (Position atStartOfLapWithSquareNumbers: squareCount)
				 shieldedWith: 3
				 holding: cards) ].
	^ ships
]

{ #category : 'instance creation' }
Game class >> gamePlayedBy: shipNames on: aBoard toPlayFor: aLapGoal drawingFrom: aDeck [

	| ships |
	self checkValidShipNames: shipNames.
	self checkValidLapCount: aLapGoal.
	self checkValidDeck: aDeck forShips: shipNames.

	ships := self
		         createShipsNamed: shipNames
		         on: aBoard numberOfSquares
		         drawingFrom: aDeck.

	^ self new
		  initializeWith: ships
		  on: aBoard
		  toPlayFor: aLapGoal
		  drawingFrom: aDeck
]

{ #category : 'actions' }
Game >> applyCancellationTo: aTarget [

	| aCardToBeCancelled |
	aCardToBeCancelled := activeCards
		                      detect: [ :aCard |
			                      aCard name = aTarget cardName and: [
				                      aCard ownerName = aTarget shipName ] ]
		                      ifNone: [
		                      Error signal:
			                      'Targeted Card is not within active permanent cards' ].

	activeCards remove: aCardToBeCancelled.
	(replayedEffects includes: aCardToBeCancelled)
		ifTrue: [ replayedEffects remove: aCardToBeCancelled ]
		ifFalse: [ deck discard: aCardToBeCancelled ]
]

{ #category : 'actions' }
Game >> applyRedoTo: aTarget from: aShip [

	| aReplayedCard |
	lastCardPlayed checkIfPresent.
	aReplayedCard := lastCardPlayed class withoutOwner.
	aShip checkCanPlay: aReplayedCard whenTurnOf: ships first.

	aTarget shipName
		ifEmpty: [ aReplayedCard initializeOwnedBy: aShip ]
		ifNotEmpty: [
			aReplayedCard
				initializeOwnedBy: aShip
				targetedTo: (self searchShipByName: aTarget shipName) ].

	aReplayedCard playIn: self alongWith: activeCards targetedAt: aTarget.
	aReplayedCard isPermanent ifTrue: [
		replayedEffects add: aReplayedCard ]
]

{ #category : 'actions' }
Game >> applyRepeatTo: aTarget [

	| aTargetShip |
	aTargetShip := self searchShipByName: aTarget shipName.

	shipManager landShip: aTargetShip atSquare: nextSquare on: board
]

{ #category : 'accessing' }
Game >> cardsInHandOf: aShipName [

	| aShip |
	aShip := self searchShipByName: aShipName.

	^ aShip cardsInHand
]

{ #category : 'actions' }
Game >> checkForActiveGame [

	self isGameFinished ifTrue: [ Error signal: 'The game has finished' ].
	^ true
]

{ #category : 'actions' }
Game >> checkIfAllowedToPlay: aShip [

	(shipManager hasTurnSkips: aShip) ifFalse: [ ^ self ].
	shipManager consumeTurnSkip: aShip.
	Error signal: aShip playerName , ' must skip this turn'
]

{ #category : 'initialization' }
Game >> initializeWith: aSetOfShips on: aBoard toPlayFor: aNumberOfLaps drawingFrom: aDeck [

	ships := aSetOfShips copy.
	lapsGoal := aNumberOfLaps.
	activeCards := OrderedCollection new.
	replayedEffects := OrderedCollection new.
	deck := aDeck.
	shipManager := ShipManager
		               withShips: ships
		               andActiveCards: activeCards
		               drawingFrom: deck.
	board := aBoard.
	nextSquare := EmptySquare new.
	lastCardPlayed := NullCard new
]

{ #category : 'accessing' }
Game >> isGameFinished [

	^ ships anySatisfy: [ :aShip | aShip hasReachedLap: lapsGoal ]
]

{ #category : 'accessing' }
Game >> lapCountOf: aShipName [

	| aShip |
	aShip := self searchShipByName: aShipName.

	^ aShip lapCount
]

{ #category : 'actions' }
Game >> play [

	| diceOutcome aShip |
	self checkForActiveGame.
	aShip := ships addLast: ships removeFirst.
	self checkIfAllowedToPlay: aShip.
	diceOutcome := board rollDiceFor: aShip with: activeCards.
	shipManager moveShip: aShip to: diceOutcome.
	nextSquare := board squareAt: aShip boardPosition.
	shipManager landShip: aShip atSquare: nextSquare on: board
]

{ #category : 'actions' }
Game >> playCard: aCard from: aShip targetedAt: aTarget [

	aCard playIn: self alongWith: activeCards targetedAt: aTarget.
	aShip removeCard: aCard.
	aCard isPermanent ifFalse: [ deck discard: aCard ]
]

{ #category : 'accessing' }
Game >> positionOf: aShipName [

	| aShip |
	aShip := self searchShipByName: aShipName.

	^ aShip boardPosition
]

{ #category : 'accessing' }
Game >> rank: aSetOfShips [

	| shipsOrderedByRanking |
	shipsOrderedByRanking := aSetOfShips sorted: [ :aShip :anotherShip |
		                         aShip hasGreaterPosition: anotherShip ].

	^ OrderedCollection withAll: shipsOrderedByRanking
]

{ #category : 'accessing' }
Game >> rankingOf: aShipName [

	| aShip |
	aShip := self searchShipByName: aShipName.

	^ (self rank: ships) indexOf: aShip
]

{ #category : 'actions' }
Game >> reinforceShipWithAShield: aShipName [

	| aShip |
	aShip := self searchShipByName: aShipName.
	aShip reinforceWithAShield
]

{ #category : 'actions' }
Game >> searchShipByName: aShipName [

	^ ships
		  detect: [ :aShip | aShip playerName = aShipName ]
		  ifNone: [ Error signal: 'No ship by that name exists in the game' ]
]

{ #category : 'accessing' }
Game >> shieldfOf: aShipName [

	| aShip |
	aShip := self searchShipByName: aShipName.

	^ aShip shields
]

{ #category : 'actions' }
Game >> skip [

	| aShip |
	self checkForActiveGame.
	aShip := ships addLast: ships removeFirst.
	aShip rechargeShields
]

{ #category : 'actions' }
Game >> throw: aCardName from: aShipName [

	| aShip aCard |
	aShip := self searchShipByName: aShipName.

	aCard := aShip throw: aCardName whenTurnOf: (ships at: 1).

	self playCard: aCard from: aShip targetedAt: (Target ship: '')
]

{ #category : 'actions' }
Game >> throw: aCardName from: aShipName to: aTarget [

	| aShip aCard aTargetShip |
	aShip := self searchShipByName: aShipName.
	aTargetShip := self searchShipByName: aTarget shipName.

	aCard := aShip
		         throw: aCardName
		         whenTurnOf: (ships at: 1)
		         to: aTargetShip.

	self playCard: aCard from: aShip targetedAt: aTarget
]

{ #category : 'actions' }
Game >> updateLastPlayedCard: aCard [

	lastCardPlayed := aCard
]

{ #category : 'accessing' }
Game >> winner [

	self isGameFinished ifFalse: [
		Error signal: 'The game is still being played' ].

	^ ((self rank: ships) at: 1) playerName
]

{ #category : 'actions' }
Game >> doubleNextBattleRollOf: aShipName [

	| aShip |
	aShip := self searchShipByName: aShipName.
	shipManager doubleNextBattleRollOf: aShip
]

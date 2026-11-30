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

	| cardToBeCancelled |
	cardToBeCancelled := activeCards
		                     detect: [ :aCard |
			                     aCard name = aTarget cardName and: [
				                     aCard ownerName = aTarget shipName ] ]
		                     ifNone: [
		                     Error signal:
			                     'Targeted Card is not within active permanent cards' ].

	activeCards remove: cardToBeCancelled.
	(replayedEffects includes: cardToBeCancelled)
		ifTrue: [ replayedEffects remove: cardToBeCancelled ]
		ifFalse: [ deck discard: cardToBeCancelled ]
]

{ #category : 'actions' }
Game >> applyRedoTo: aTarget from: aShip [

	| replayedCard |
	lastCardPlayed checkIfPresent.
	replayedCard := lastCardPlayed class withoutOwner.
	aShip checkCanPlay: replayedCard whenTurnOf: ships first.

	aTarget shipName
		ifEmpty: [ replayedCard initializeOwnedBy: aShip ]
		ifNotEmpty: [
			replayedCard
				initializeOwnedBy: aShip
				targetedTo: (self searchShipByName: aTarget shipName) ].

	replayedCard playIn: self alongWith: activeCards targetedAt: aTarget.
	replayedCard isPermanent ifTrue: [ replayedEffects add: replayedCard ]
]

{ #category : 'actions' }
Game >> applyRepeatTo: aTarget [

	| targetedShip |
	targetedShip := self searchShipByName: aTarget shipName.

	shipManager landShip: targetedShip atSquare: nextSquare on: board
]

{ #category : 'accessing' }
Game >> cardsInHandOf: aShipName [

	| queriedShip |
	queriedShip := self searchShipByName: aShipName.

	^ queriedShip cardsInHand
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

	^ ships anySatisfy: [ :ship | ship hasReachedLap: lapsGoal ]
]

{ #category : 'accessing' }
Game >> lapCountOf: aShipName [

	| queriedShip |
	queriedShip := self searchShipByName: aShipName.

	^ queriedShip lapCount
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

	| queriedShip |
	queriedShip := self searchShipByName: aShipName.

	^ queriedShip boardPosition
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

	| queriedShip |
	queriedShip := self searchShipByName: aShipName.

	^ (self rank: ships) indexOf: queriedShip
]

{ #category : 'actions' }
Game >> reinforceShipWithAShield: aShipName [

	| aShip |
	aShip := self searchShipByName: aShipName.
	aShip reinforceWithAShield
]

{ #category : 'actions' }
Game >> searchShipByName: queriedShipName [

	^ ships detect: [ :aShip | aShip playerName = queriedShipName ]
		   ifNone: [
		   Error signal: 'No ship by that name exists in the game' ]
]

{ #category : 'accessing' }
Game >> shieldfOf: aShipName [

	| queriedShip |
	queriedShip := self searchShipByName: aShipName.

	^ queriedShip shields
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

	| queriedShip card |
	queriedShip := self searchShipByName: aShipName.

	card := queriedShip throw: aCardName whenTurnOf: (ships at: 1).

	self playCard: card from: queriedShip targetedAt: (Target ship: '')
]

{ #category : 'actions' }
Game >> throw: aCardName from: aShipName to: aTarget [

	| queriedShip card queriedTargetShip |
	queriedShip := self searchShipByName: aShipName.
	queriedTargetShip := self searchShipByName: aTarget shipName.

	card := queriedShip
		        throw: aCardName
		        whenTurnOf: (ships at: 1)
		        to: queriedTargetShip.

	self playCard: card from: queriedShip targetedAt: aTarget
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

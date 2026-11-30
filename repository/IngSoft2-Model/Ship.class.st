"
Represents a player of the Game. 
"
Class {
	#name : 'Ship',
	#superclass : 'Object',
	#instVars : [
		'playerName',
		'position',
		'shields',
		'maxShields',
		'cardsInHand'
	],
	#category : 'IngSoft2-Model-Game',
	#package : 'IngSoft2-Model',
	#tag : 'Game'
}

{ #category : 'accessing' }
Ship class >> for: aPlayerName startingAt: aPosition shieldedWith: aNumberOfShields holding: cards [

	^ self new
		  initializeFor: aPlayerName
		  startingAt: aPosition
		  shieldedWith: aNumberOfShields
		  holding: cards
]

{ #category : 'accessing' }
Ship >> boardPosition [

	^ position square
]

{ #category : 'actions' }
Ship >> breakAShield [

	shields > 0 ifTrue: [ shields := shields - 1 ]
]

{ #category : 'accessing' }
Ship >> cardsInHand [

	^ cardsInHand collect: [ :aCard | aCard name ]
]

{ #category : 'validating' }
Ship >> checkCanPlay: aCard whenTurnOf: aShip [

	(aCard isPermanent and: self playerName ~= aShip playerName) ifTrue: [
		Error signal:
			'The ship is trying to use a permanent card out of its turn' ]
]

{ #category : 'actions' }
Ship >> drawCard: aCard [
		
	cardsInHand add: aCard
]

{ #category : 'finding/searching' }
Ship >> findCardInHandNamed: aCardName [

	^ cardsInHand detect: [ :aCard |
		aCard name = aCardName ]
	
		ifNone: [ Error signal: 'The ship does not have this card' ]
]

{ #category : 'actions' }
Ship >> goToFirstSquare [

	position := position goToStartOfLap
]

{ #category : 'comparing' }
Ship >> hasGreaterPosition: anotherShip [

	^  position isGreaterThan: (anotherShip position)
]

{ #category : 'testing' }
Ship >> hasReachedLap: lapsGoal [

	^ position lap = lapsGoal
]

{ #category : 'accessing' }
Ship >> hasShields [

	^ shields > 0
]

{ #category : 'accessing' }
Ship >> initializeFor: aPlayerName startingAt: aPosition shieldedWith: aNumberOfShields holding: cards [

	playerName := aPlayerName.
	position := aPosition.
	shields := aNumberOfShields.
	maxShields := aNumberOfShields.
	cardsInHand := cards
]

{ #category : 'accessing' }
Ship >> isAtTheSameSquareAs: anotherShip [

	^ position hasEqualPosition: anotherShip position
]

{ #category : 'accessing' }
Ship >> lapCount [

	^ position lap
]

{ #category : 'actions' }
Ship >> moveBackwardsBy: aPosition [

	position := position decreaseBy: aPosition
]

{ #category : 'actions' }
Ship >> moveForwardBy: aSquareDistance [

	position := position increaseBy: aSquareDistance
]

{ #category : 'accessing' }
Ship >> playerName [

	^ playerName
]

{ #category : 'accessing' }
Ship >> position [

	^ position
]

{ #category : 'actions' }
Ship >> rechargeShields [

	shields := maxShields
]

{ #category : 'actions' }
Ship >> reinforceWithAShield [

	maxShields := maxShields + 1.
	shields := shields + 1
]

{ #category : 'actions' }
Ship >> removeCard: aCard [

	cardsInHand remove: aCard
]

{ #category : 'accessing' }
Ship >> shields [

	^ shields
]

{ #category : 'actions' }
Ship >> throw: aCardName whenTurnOf: aShip [

	| aCard |
	aCard := self findCardInHandNamed: aCardName.
	self checkCanPlay: aCard whenTurnOf: aShip.

	^ aCard initializeOwnedBy: self
]

{ #category : 'actions' }
Ship >> throw: aCardName whenTurnOf: aShip to: aTargetShip [

	| aCard |
	aCard := self findCardInHandNamed: aCardName.
	self checkCanPlay: aCard whenTurnOf: aShip.

	^ aCard initializeOwnedBy: self targetedTo: aTargetShip
]

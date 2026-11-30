"
Manages played cards, active effects, Redo and discards while preserving physical card identity.
"
Class {
	#name : 'CardManager',
	#superclass : 'Object',
	#instVars : [
		'activeCards',
		'lastCardPlayed',
		'replayedEffects',
		'deck'
	],
	#category : 'IngSoft2-Model-Card',
	#package : 'IngSoft2-Model',
	#tag : 'Card'
}

{ #category : 'instance creation' }
CardManager class >> drawingFrom: aDeck [

	^ self new initializeDrawingFrom: aDeck
]

{ #category : 'actions' }
CardManager >> activate: aCard [

	activeCards add: aCard
]

{ #category : 'actions' }
CardManager >> cancel: aTarget [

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

{ #category : 'checking' }
CardManager >> checkCanHire: aTarget [

	| activeMercenaryCards |
	activeMercenaryCards := activeCards select: [ :aCard |
		                        aCard name = 'Mercenary Card' ].
	(activeMercenaryCards anySatisfy: [ :aCard |
		 aCard hasTarget: aTarget ]) ifTrue: [
		Error signal: 'Ship has already been hired as mercenary' ]
]

{ #category : 'accessing' }
CardManager >> extraRollFor: aShip [

	| extraPointsForThrow |
	extraPointsForThrow := 0.
	activeCards do: [ :aCard |
		extraPointsForThrow := extraPointsForThrow
		                       + (aCard applyThrowEffectFor: aShip) ].
	^ extraPointsForThrow
]

{ #category : 'initialization' }
CardManager >> initializeDrawingFrom: aDeck [

	activeCards := OrderedCollection new.
	lastCardPlayed := NullCard new.
	replayedEffects := OrderedCollection new.
	deck := aDeck
]

{ #category : 'accessing' }
CardManager >> mercenariesOf: aShip [

	| shipWithMercenaries |
	shipWithMercenaries := OrderedCollection new.
	shipWithMercenaries add: aShip.
	activeCards do: [ :aCard |
		aCard applyMercenaryEffectFor: aShip in: shipWithMercenaries ].
	^ shipWithMercenaries
]

{ #category : 'actions' }
CardManager >> play: aCard from: aShip in: aGame targetedAt: aTarget [

	aCard playIn: aGame managedBy: self targetedAt: aTarget.
	aShip removeCard: aCard.
	aCard isPermanent ifFalse: [ deck discard: aCard ]
]

{ #category : 'actions' }
CardManager >> replayLastCardFrom: aShip whenTurnOf: aTurnShip targetedAt: aTarget in: aGame [

	| aReplayedCard |
	lastCardPlayed checkIfPresent.
	aReplayedCard := lastCardPlayed class withoutOwner.
	aShip checkCanPlay: aReplayedCard whenTurnOf: aTurnShip.

	aTarget shipName
		ifEmpty: [ aReplayedCard initializeOwnedBy: aShip ]
		ifNotEmpty: [
			aReplayedCard
				initializeOwnedBy: aShip
				targetedTo: (aGame searchShipByName: aTarget shipName) ].

	aReplayedCard playIn: aGame managedBy: self targetedAt: aTarget.
	aReplayedCard isPermanent ifTrue: [
		replayedEffects add: aReplayedCard ]
]

{ #category : 'actions' }
CardManager >> updateLastPlayedCard: aCard [

	lastCardPlayed := aCard
]

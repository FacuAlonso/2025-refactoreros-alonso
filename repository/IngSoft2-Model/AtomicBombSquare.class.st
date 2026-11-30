"
A square that sends all ships to the start of their current lap and breaks one shield each. Does not trigger battles.
"
Class {
	#name : 'AtomicBombSquare',
	#superclass : 'Object',
	#category : 'IngSoft2-Model-SquareType',
	#package : 'IngSoft2-Model',
	#tag : 'SquareType'
}

{ #category : 'actions' }
AtomicBombSquare >> applyEffectTo: shipList forShip: aShip on: aBoard managedBy: aShipManager [

	shipList do: [ :ship |
		ship goToFirstSquare.
		ship breakAShield ]
]

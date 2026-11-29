"
A square that moves the ship back 4 squares and checks for battles.
"
Class {
	#name : 'BlackHoleSquare',
	#superclass : 'Object',
	#category : 'IngSoft2-Model-SquareType',
	#package : 'IngSoft2-Model',
	#tag : 'SquareType'
}

{ #category : 'actions' }
BlackHoleSquare >> applyEffectTo: shipList forShip: aShip on: aBoard managedBy: aShipManager [

	aShip moveBackwardsBy: 4.
	aShipManager checkBattles: aShip on: aBoard 
]

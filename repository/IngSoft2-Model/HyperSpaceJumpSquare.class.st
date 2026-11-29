"
A square that moves the ship forward 4 squares, breaks one shield and checks for battles.
"
Class {
	#name : 'HyperSpaceJumpSquare',
	#superclass : 'Object',
	#category : 'IngSoft2-Model-SquareType',
	#package : 'IngSoft2-Model',
	#tag : 'SquareType'
}

{ #category : 'actions' }
HyperSpaceJumpSquare >> applyEffectTo: shipList forShip: aShip on: aBoard managedBy: aShipManager [

	aShip moveForwardBy: 4.
	aShip breakAShield.
	aShipManager checkBattles: aShip on: aBoard
]

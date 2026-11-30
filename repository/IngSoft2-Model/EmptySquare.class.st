"
A square that only checks for battles, without moving ships.
"
Class {
	#name : 'EmptySquare',
	#superclass : 'Object',
	#category : 'IngSoft2-Model-SquareType',
	#package : 'IngSoft2-Model',
	#tag : 'SquareType'
}

{ #category : 'actions' }
EmptySquare >> applyEffectTo: shipList forShip: aShip on: aBoard managedBy: aShipManager [

	aShipManager checkBattles: aShip on: aBoard
]

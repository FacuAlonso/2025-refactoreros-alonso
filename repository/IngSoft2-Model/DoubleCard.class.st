"
An instant card that doubles a selected ship's roll in its next battle.
"
Class {
	#name : 'DoubleCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Model-Card-Instantaneous',
	#package : 'IngSoft2-Model',
	#tag : 'Card-Instantaneous'
}

{ #category : 'instance creation' }
DoubleCard class >> withoutOwner [

	^ self new
]

{ #category : 'checking' }
DoubleCard >> checkIfPresent [
]

{ #category : 'initialization' }
DoubleCard >> initializeOwnedBy: aShip targetedTo: aTargetShip [
]

{ #category : 'testing' }
DoubleCard >> isPermanent [

	^ false
]

{ #category : 'accessing' }
DoubleCard >> name [

	^ 'Double Card'
]

{ #category : 'actions' }
DoubleCard >> playIn: aGame managedBy: aCardManager targetedAt: aTarget [

	aGame doubleNextBattleRollOf: aTarget shipName.
	aCardManager updateLastPlayedCard: self
]

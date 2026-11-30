"
A permanent card that allows the ship to hire a mercenary ship as an ally
"
Class {
	#name : 'MercenaryCard',
	#superclass : 'Card',
	#instVars : [
		'owner',
		'target'
	],
	#category : 'IngSoft2-Model-Card-Permanent',
	#package : 'IngSoft2-Model',
	#tag : 'Card-Permanent'
}

{ #category : 'instance creation' }
MercenaryCard class >> withoutOwner [

	^ self new initializeOwnedBy: NullShip new targetedTo: NullShip new
]

{ #category : 'actions' }
MercenaryCard >> applyMercenaryEffectFor: aShip in: aListMercenaries [

	aShip = owner ifTrue: [ aListMercenaries add: target ]
]

{ #category : 'actions' }
MercenaryCard >> applyThrowEffectFor: aShip [

	^ 0
]

{ #category : 'checking' }
MercenaryCard >> checkIfPresent [
]

{ #category : 'testing' }
MercenaryCard >> hasTarget: aTarget [

	^ target playerName = aTarget shipName
]

{ #category : 'initialization' }
MercenaryCard >> initializeOwnedBy: aShip targetedTo: anotherShip [

	owner := aShip.
	target := anotherShip 
]

{ #category : 'testing' }
MercenaryCard >> isPermanent [

	^ true
]

{ #category : 'accessing' }
MercenaryCard >> name [

	^ 'Mercenary Card'
]

{ #category : 'accessing' }
MercenaryCard >> ownerName [

	^ owner playerName
]

{ #category : 'actions' }
MercenaryCard >> playIn: aGame managedBy: aCardManager targetedAt: aTarget [

	aCardManager checkCanHire: aTarget.
	aCardManager activate: self.
	aCardManager updateLastPlayedCard: self
]

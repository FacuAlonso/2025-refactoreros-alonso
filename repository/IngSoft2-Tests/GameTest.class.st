Class {
	#name : 'GameTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests-gameTest',
	#package : 'IngSoft2-Tests',
	#tag : 'gameTest'
}

{ #category : 'helpers' }
GameTest >> deckForInitialDealOf: shipNames [

	| initialCards |
	initialCards := (1 to: shipNames size * 2) collect: [ :index |
		                DummyCard new ].

	^ Deck withCards: initialCards
]

{ #category : 'failure tests' }
GameTest >> should: anErrorBlock raise: errorClass withMessageText: errorMessage [

	self
		should: anErrorBlock
		raise: errorClass
		withExceptionDo: [ :error |
		self assert: (error messageText) equals: errorMessage ]
]

{ #category : 'tests' }
GameTest >> testA01WhenAShipReachesTheGoalAndWinsThenValid [

	| aGame dice squareGenerator shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 10 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 1
		         drawingFrom: aDeck.

	aGame play.

	self assert: aGame winner equals: 'Player 1'
]

{ #category : 'tests' }
GameTest >> testA02WhenAShipReachesTheGoalButTheOtherShipIsTheWinnerThenInvalid [

	| aGame dice squareGenerator shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 4 10 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 2' 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 1
		         drawingFrom: aDeck.

	aGame play.
	aGame play.

	self deny: aGame winner equals: 'Player 2'
]

{ #category : 'tests' }
GameTest >> testA03WhenAShipSurpassesTheGoalYetItsPositionIsNotGreaterThanBoardLimitThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeck |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 15 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 1
		         drawingFrom: aDeck.

	aGame play.

	self assert: (aGame positionOf: 'Player 1') < aBoardSize
]

{ #category : 'tests' }
GameTest >> testA04WhenAGameIsAskedForPositionOfInexistingShipThenFails [

	| aGame dice squareGenerator shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 1
		         drawingFrom: aDeck.

	aGame play.

	self
		should: [ aGame positionOf: 'Player 2' ]
		raise: Error
		withMessageText: 'No ship by that name exists in the game'
]

{ #category : 'tests' }
GameTest >> testA05WhenBoardGameIsCreatedWithDuplicatedShipNamesThenFails [

	| dice squareGenerator shipNames aBoard |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 1' ).

	self
		should: [
			Game
				gamePlayedBy: shipNames
				on: aBoard
				toPlayFor: 1
				drawingFrom: Deck withNoCards ]
		raise: Error
		withMessageText: 'Player 1 listed more than once'
]

{ #category : 'tests' }
GameTest >> testA06WhenAGameIsCreatedWithNoShipsThenFails [

	| dice squareGenerator shipNames aBoard |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #(  ).

	self
		should: [
			Game
				gamePlayedBy: shipNames
				on: aBoard
				toPlayFor: 1
				drawingFrom: Deck withNoCards ]
		raise: Error
		withMessageText: 'At least one ship is required'
]

{ #category : 'tests' }
GameTest >> testA07WhenABoardIsCreatedWithZeroDieThenFails [

	| dice squareGenerator aBoard |
	dice := OrderedCollection new.
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	

	self
		should: [ aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.]
		raise: Error
		withMessageText: 'At least one die is required'
]

{ #category : 'tests' }
GameTest >> testA08WhenBoardIsCreatedWithLessThanTwoSquaresThenFails [

	| dice squareGenerator |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 15 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.

	self
		should: [
			Board
				populatedBy: squareGenerator
				anAmountOf: 1
				withTotalDistanceOf: (Parsec amount: 50)
				toBePlayedOnRolling: dice ]
		raise: Error
		withMessageText: 'Square count should be equal or higher than 2'
]

{ #category : 'tests' }
GameTest >> testA09WhenAShipWinsAndGameFinishesThenValid [

	| aGame dice squareGenerator shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 10 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 1
		         drawingFrom: aDeck.

	aGame play.

	self assert: aGame isGameFinished
]

{ #category : 'tests' }
GameTest >> testB01WhenLapsGoalIsNotReachedAndGameIsFinishedThenInvalid [

	| aGame dice squareGenerator shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 10 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.

	aGame play.

	self deny: aGame isGameFinished
]

{ #category : 'tests' }
GameTest >> testB02WhenShipsLandsPastSquareCountAndLapsIncreasesThenValid [

	| aGame dice squareGenerator shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 10 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.

	aGame play.

	self assert: (aGame lapCountOf: (shipNames at: 1)) equals: 1
]

{ #category : 'tests' }
GameTest >> testB03WhenAShipLandsPastLapLimitAndItsPositionCirclesBackThenValid [

	| aGame dice squareGenerator shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 15 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.

	aGame play.

	self assert: (aGame positionOf: (shipNames at: 1)) equals: 6
]

{ #category : 'tests' }
GameTest >> testB04WhenBoardIsCreatedWithInvalidLapCountThenFails [

	| dice squareGenerator shipNames aBoard |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).

	self
		should: [
			Game
				gamePlayedBy: shipNames
				on: aBoard
				toPlayFor: 0
				drawingFrom: Deck withNoCards ]
		raise: Error
		withMessageText: 'Lap count must be equal or higher than 1'
]

{ #category : 'tests' }
GameTest >> testB05WhenAShipIsBehindAnotherOneAndItIsRankedAsSecondThenValid [

	| aGame dice squareGenerator shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 4 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 1
		         drawingFrom: aDeck.

	aGame play.
	aGame play.

	self assert: (aGame rankingOf: 'Player 1') equals: 2
]

{ #category : 'tests' }
GameTest >> testB06WhenAShipLandsOnAtomicBombAndAllShipsGoBackToFirstSquareThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 4 3 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 AtomicBombSquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame play.
	aGame play.
	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 1
]

{ #category : 'tests' }
GameTest >> testB07WhenAShipLandsOnAtomicBombAndAllShipsLoseAShieldThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 4 3 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 AtomicBombSquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame play.
	aGame play.
	aGame play.

	self assert: (aGame shieldfOf: 'Player 1') equals: 2
]

{ #category : 'tests' }
GameTest >> testB08WhenAShipLandsOnBlackHoleAndGoesBack4SquaresThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 5 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 BlackHoleSquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 2
]

{ #category : 'tests' }
GameTest >> testB09WhenAShipLandsOnHyperSpaceJumpAndAdvances4SquaresThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 1 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 HyperSpaceJumpSquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 6
]

{ #category : 'tests' }
GameTest >> testB10WhenAShipLandsOnHyperSpaceJumpAndLoseAShieldThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 1 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 HyperSpaceJumpSquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame play.

	self assert: (aGame shieldfOf: 'Player 1') equals: 2
]

{ #category : 'tests' }
GameTest >> testB11WhenAShipLandsOnMoonWalkAndShipStaysInPositionButOtherShipsGoBackThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 4 3 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 (MoonWalkSquare withBackwardsPush: 2).
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame play.
	aGame play.
	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 1.
	self assert: (aGame positionOf: 'Player 2') equals: 3.
	self assert: (aGame positionOf: 'Player 3') equals: 4
]

{ #category : 'tests' }
GameTest >> testB12WhenAShipLandsOnWormHoleEntranceAndLandsOnExitThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 1 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 (WormHoleSquare withEntranceAt: 2 andExitAt: 5).
		                 EmptySquare new.
		                 EmptySquare new.
		                 (WormHoleSquare withEntranceAt: 2 andExitAt: 5).
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 5
]

{ #category : 'tests' }
GameTest >> testB13WhenAShipLandsOnWormHoleExitAndLandsOnEntranceThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 4 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 (WormHoleSquare withEntranceAt: 2 andExitAt: 5).
		                 EmptySquare new.
		                 EmptySquare new.
		                 (WormHoleSquare withEntranceAt: 2 andExitAt: 5).
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 2
]

{ #category : 'tests' }
GameTest >> testB14WhenAShipLandsOnASquareWithAnotherShipThenTheyBattleAndOnlyLoserGoesBackToLapStartThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 2 20 8 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 15)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 1
		         drawingFrom: aDeck.

	aGame play.
	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 1.
	self assert: (aGame positionOf: 'Player 2') equals: 3
]

{ #category : 'tests' }
GameTest >> testB15WhenAShipLandsOnASquareWithAnotherShipThenTheyBattleAndLoserGetsAShieldBrokenThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 2 20 8 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 15)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 1
		         drawingFrom: aDeck.

	aGame play.
	aGame play.

	self assert: (aGame shieldfOf: 'Player 1') equals: 2.
	self assert: (aGame shieldfOf: 'Player 2') equals: 3
]

{ #category : 'tests' }
GameTest >> testB16WhenAShipThatJustLostOneShieldDecidesToSkipItsTurnAndShieldsGetRechargedThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 2 20 18 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 15)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 4
		         drawingFrom: aDeck.

	aGame play.
	aGame play.
	aGame skip.

	self assert: (aGame shieldfOf: 'Player 1') equals: 3
]

{ #category : 'tests' }
GameTest >> testB17WhenAShipLandsOnHyperJumpAndAdvancesAccordingToParsecsRewardsThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 1 1 1 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 (HyperJumpSquare withRewards: {
				                  (LightYear amount: 18).
				                  (LightYear amount: 12).
				                  (LightYear amount: 6) }).
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (LightYear amount: 30)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame play.
	aGame play.
	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 5.
	self assert: (aGame positionOf: 'Player 2') equals: 4.
	self assert: (aGame positionOf: 'Player 3') equals: 3
]

{ #category : 'tests' }
GameTest >> testB18WhenAShipLandsOnExhaustedHyperJumpAndAdvancesAccordingToRecycledParsecsRewardsThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 1 1 1 1 3 )).

	aSetOfSquares := {
		                 EmptySquare new.
		                 (HyperJumpSquare withRewards: {
				                  (LightYear amount: 22).
				                  (LightYear amount: 18).
				                  (LightYear amount: 12) }).
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (LightYear amount: 30)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	5 timesRepeat: [ aGame play ].

	self assert: (aGame positionOf: 'Player 1') equals: 1.
	self assert: (aGame positionOf: 'Player 2') equals: 6.
	self assert: (aGame positionOf: 'Player 3') equals: 4
]

{ #category : 'tests' }
GameTest >> testB19WhenAShipLosesAllShieldsAndtSkipsTwoTurnsAndRechargesThenValid [

	| aGame aBoard dice |
	dice := OrderedCollection new.
	dice add:
		(LoadedDie withSetNumbers: #( 1 1 8 1 1 1 8 1 2 1 8 1 1 1 1 )).

	aBoard := Board
		          populatedBy: SquareGenerator withOnlyEmptySquares
		          anAmountOf: 20
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom:
		         (self deckForInitialDealOf: #( 'Player 1' 'Player 2' )).

	5 timesRepeat: [ aGame play ].

	self assert: (aGame shieldfOf: 'Player 1') equals: 0.

	aGame play.

	self
		should: [ aGame play ]
		raise: Error
		withMessageText: 'Player 1 must skip this turn'.

	self assert: (aGame shieldfOf: 'Player 1') equals: 0.

	aGame play.

	self
		should: [ aGame play ]
		raise: Error
		withMessageText: 'Player 1 must skip this turn'.

	self assert: (aGame shieldfOf: 'Player 1') equals: 3.

	aGame play.
	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 2
]

{ #category : 'tests' }
GameTest >> testC01WhenShipIsCreatedWithTwoCardsThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeck |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #(  )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 1
		         drawingFrom: aDeck.

	self assert: (aGame cardsInHandOf: 'Player 1') size equals: 2
]

{ #category : 'tests' }
GameTest >> testC02WhenShipLandsOnDrawCardSquareAndObtainsANewCardThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 EmptySquare new.
		                 DrawCardSquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).
	aDeck := Deck withCards: {
			         SpeedCard new.
			         SpeedCard new.
			         AccelerationCard new }.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.
	aGame play.

	self assert: (aGame cardsInHandOf: 'Player 1') size equals: 3
]

{ #category : 'tests' }
GameTest >> testC03WhenAShipPlaysAccelerationCardAndAllShipsIncrementTheirDiceRollThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 5 7 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).

	aDeckOfCards := {
		                AccelerationCard withoutOwner.
		                AccelerationCard withoutOwner.
		                AccelerationCard withoutOwner.
		                AccelerationCard withoutOwner.
		                AccelerationCard withoutOwner.
		                AccelerationCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame throw: 'Acceleration Card' from: 'Player 1'.
	aGame play.
	aGame play.
	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 5.
	self assert: (aGame positionOf: 'Player 2') equals: 7.
	self assert: (aGame positionOf: 'Player 3') equals: 9
]

{ #category : 'tests' }
GameTest >> testC04WhenShipPlaysACardThatDoesNotHaveInHandThenItFails [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #(  )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).

	aDeckOfCards := {
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).
		
	self
		should: [ aGame throw: 'Acceleration Card' from: 'Player 1' ]
		raise: Error
		withMessageText: 'The ship does not have this card'
]

{ #category : 'tests' }
GameTest >> testC05WhenAShipPlaysAPermanentCardOutOfItsTurnThenItFails [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).

	aDeckOfCards := {
		                AccelerationCard withoutOwner.
		                AccelerationCard withoutOwner.
		                AccelerationCard withoutOwner.
		                AccelerationCard withoutOwner.
		                AccelerationCard withoutOwner.
		                AccelerationCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	self
		should: [ aGame throw: 'Acceleration Card' from: 'Player 2' ]
		raise: Error
		withMessageText: 'The ship is trying to use a permanent card out of its turn'


]

{ #category : 'tests' }
GameTest >> testC06WhenAShipPlaysSpeedCardAndItIncrementItsDiceRollThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 5 7 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).

	aDeckOfCards := {
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame play.
	aGame throw: 'Speed Card' from: 'Player 2' to: (Target ship: 'Player 2').
	aGame play.
	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 4.
	self assert: (aGame positionOf: 'Player 2') equals: 7.
	self assert: (aGame positionOf: 'Player 3') equals: 8
]

{ #category : 'tests' }
GameTest >> testC07WhenACancellationCardIsPlayedAndThePermanentCardIsDeactivatedThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 5 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' ).

	aDeckOfCards := {
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                CancellationCard withoutOwner.
		                CancellationCard withoutOwner } asOrderedCollection.

	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame throw: 'Speed Card' from: 'Player 1' to:(Target ship: 'Player 1').
	aGame throw: 'Cancellation Card' from: 'Player 2' to: (Target ship: 'Player 1' whoPlayed: 'Speed Card').
	aGame play.
	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 4
]

{ #category : 'tests' }
GameTest >> testC08WhenACancellationCardIsPlayedAndTheTargetCardIsNotActiveThenItFails [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 5 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' ).

	aDeckOfCards := {
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                CancellationCard withoutOwner.
		                CancellationCard withoutOwner } asOrderedCollection.

	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame play.

	self
		should: [
			aGame
				throw: 'Cancellation Card'
				from: 'Player 2'
				to: (Target ship: 'Player 1' whoPlayed: 'Speed Card') ]
		raise: Error
		withMessageText: 'Targeted Card is not within active permanent cards'
]

{ #category : 'tests' }
GameTest >> testC09WhenACancellationCardTargetsANonPermanentCardThenItFails [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 5 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' ).

	aDeckOfCards := {
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                CancellationCard withoutOwner.
		                CancellationCard withoutOwner } asOrderedCollection.

	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame play.

	self
		should: [
			aGame
				throw: 'Cancellation Card'
				from: 'Player 2'
				to: (Target ship: 'Player 1' whoPlayed: 'Cancellation Card') ]
		raise: Error
		withMessageText: 'Targeted Card is not within active permanent cards'
]

{ #category : 'tests' }
GameTest >> testC10WhenARedoCardIsPlayedAfterAPermanentCardAndHasTheSameEffectThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 5 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' ).

	aDeckOfCards := {
		                AccelerationCard withoutOwner.
		                AccelerationCard withoutOwner.
		                RedoCard withoutOwner.
		                RedoCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame throw: 'Acceleration Card' from: 'Player 1'.
	aGame play.
	aGame throw: 'Redo Card' from: 'Player 2'.
	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 5.
	self assert: (aGame positionOf: 'Player 2') equals: 8
]

{ #category : 'tests' }
GameTest >> testC11WhenARedoCardIsPlayedWithoutACardPlayedPreviouslyThenItFails [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' ).

	aDeckOfCards := {
		                RedoCard withoutOwner.
		                RedoCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	self
		should: [ aGame throw: 'Redo Card' from: 'Player 1' ]
		raise: Error
		withMessageText: 'No card has been played yet'
]

{ #category : 'tests' }
GameTest >> testC12WhenARedoCardIsPlayedByAShipAndItActivatesForAnotherPlayerThenIsValid [

    | aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
    aBoardSize := 10.
    dice := OrderedCollection new.
    dice add: (LoadedDie withSetNumbers: #( 3 5 2 )).
    squareGenerator := SquareGenerator withOnlyEmptySquares.
    aBoard := Board
                  populatedBy: squareGenerator
                  anAmountOf: aBoardSize
                  withTotalDistanceOf: (Parsec amount: 50)
                  toBePlayedOnRolling: dice.

    shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).

    aDeckOfCards := {
                        SpeedCard withoutOwner.
                        SpeedCard withoutOwner.
                        RedoCard withoutOwner.
                        RedoCard withoutOwner.
                        CancellationCard withoutOwner.
                        CancellationCard withoutOwner } asOrderedCollection.
    aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

    aGame throw: 'Speed Card' from: 'Player 1' to: (Target ship: 'Player 1').
    aGame play.
    aGame throw: 'Redo Card' from: 'Player 2' to: (Target ship: 'Player 3').
    aGame play.
    aGame play.

    self assert: (aGame positionOf: 'Player 1') equals: 5.
    self assert: (aGame positionOf: 'Player 2') equals: 6.
    self assert: (aGame positionOf: 'Player 3') equals: 4
]

{ #category : 'tests' }
GameTest >> testC13WhenRedoCardIsPlayedByAShipAfterAPermanentCardAndItsNotTheTurnOfTheShipThenItFails [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 5 2 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).

	aDeckOfCards := {
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                RedoCard withoutOwner.
		                RedoCard withoutOwner.
		                CancellationCard withoutOwner.
		                CancellationCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame
		throw: 'Speed Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame play.
	aGame play.

	self
		should: [
			aGame
				throw: 'Redo Card'
				from: 'Player 2'
				to: (Target ship: 'Player 3') ]
		raise: Error
		withMessageText:
		'The ship is trying to use a permanent card out of its turn'
]

{ #category : 'tests' }
GameTest >> testC14WhenARedoCardIsPlayedAfterAnInstantaneousCardAndHasTheSameEffectThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 100.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 1 11 10 5 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).

	aDeckOfCards := {
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                CancellationCard withoutOwner.
		                CancellationCard withoutOwner.
		                RedoCard withoutOwner.
		                RedoCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame
		throw: 'Speed Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame
		throw: 'Speed Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame play.
	aGame
		throw: 'Cancellation Card'
		from: 'Player 2'
		to: (Target ship: 'Player 1' whoPlayed: 'Speed Card').
	aGame play.
	aGame
		throw: 'Redo Card'
		from: 'Player 3'
		to: (Target ship: 'Player 1' whoPlayed: 'Speed Card').
	aGame play.
	aGame play.


	self assert: (aGame positionOf: 'Player 1') equals: 9
]

{ #category : 'tests' }
GameTest >> testC15WhenARedoIsPlayedAfterAnotherRedoAndHasTheSameEffectThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 20.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 1 11 10 5 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).

	aDeckOfCards := {
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                CancellationCard withoutOwner.
		                RedoCard withoutOwner.
		                RedoCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame throw: 'Speed Card' from: 'Player 1' to: (Target ship: 'Player 1').
	aGame throw: 'Speed Card' from: 'Player 1' to: (Target ship: 'Player 1').
	aGame play.
	aGame throw: 'Speed Card' from: 'Player 2' to: (Target ship: 'Player 1').
	aGame throw: 'Cancellation Card' from: 'Player 2' to: (Target ship: 'Player 1' whoPlayed: 'Speed Card').
	aGame play.
	aGame throw: 'Redo Card' from: 'Player 3' to: (Target ship: 'Player 1' whoPlayed: 'Speed Card').
	aGame throw: 'Redo Card' from: 'Player 3' to: (Target ship: 'Player 2' whoPlayed: 'Speed Card').
	aGame play.
	aGame play.


	self assert: (aGame positionOf: 'Player 1') equals: 9
]

{ #category : 'tests' }
GameTest >> testC16WhenAShipPlaysRepeatCardTargetedToItselfAndTheEffectOfTheLastSquareGetsRetriggeredThenValid [

	| aGame dice shipNames aBoard aDeckOfCards aSetOfSquares |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 1 9 1 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 EmptySquare new.
		                 (MoonWalkSquare withBackwardsPush: 4).
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 15)
		          toBePlayedOnRolling: dice.
	shipNames := #( 'Player 1' 'Player 2' ).

	aDeckOfCards := {
		                RepeatCard withoutOwner.
		                RepeatCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.

	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).


	aGame play.
	aGame play.
	aGame play.
	aGame
		throw: 'Repeat Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').


	self assert: (aGame positionOf: 'Player 2') equals: 2
]

{ #category : 'tests' }
GameTest >> testC17WhenAShipPlaysRepeatCardTargetedToOtherShipAndTheEffectOfTheLastSquareGetsRetriggeredThenValid [

	| aGame dice shipNames aBoard aDeckOfCards aSetOfSquares |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 1 5 1 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 EmptySquare new.
		                 (MoonWalkSquare withBackwardsPush: 1).
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 15)
		          toBePlayedOnRolling: dice.
	shipNames := #( 'Player 1' 'Player 2' ).

	aDeckOfCards := {
		                RepeatCard withoutOwner.
		                RepeatCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.

	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).


	aGame play.
	aGame play.
	aGame play.
	aGame
		throw: 'Repeat Card'
		from: 'Player 1'
		to: (Target ship: 'Player 2').

	self assert: (aGame positionOf: 'Player 1') equals: 2.
	self assert: (aGame positionOf: 'Player 2') equals: 5
]

{ #category : 'tests' }
GameTest >> testC18WhenAShipPlaysRepeatCardOnAnEmptySquareAndTheCardHasNoEffectThenValid [

	| aGame dice shipNames aBoard aDeckOfCards aSetOfSquares |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 1 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 15)
		          toBePlayedOnRolling: dice.
	shipNames := #( 'Player 1' 'Player 2' ).

	aDeckOfCards := {
		                RepeatCard withoutOwner.
		                RepeatCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.

	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).


	aGame play.
	aGame
		throw: 'Repeat Card'
		from: 'Player 1'
		to: (Target ship: 'Player 2').

	self assert: (aGame positionOf: 'Player 1') equals: 2.
	self assert: (aGame positionOf: 'Player 2') equals: 1
]

{ #category : 'tests' }
GameTest >> testC19WhenARepeatCardIsPlayedBeforeAnyDiceAreRolledAndTheCardHasNoEffectThenValid [

	| aGame dice shipNames aBoard aDeckOfCards aSetOfSquares |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #()).
	aSetOfSquares := {
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 15)
		          toBePlayedOnRolling: dice.
	shipNames := #( 'Player 1').

	aDeckOfCards := {
		                RepeatCard withoutOwner.
		                RepeatCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.

	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).


	aGame
		throw: 'Repeat Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').

	self assert: (aGame positionOf: 'Player 1') equals: 1.
]

{ #category : 'tests' }
GameTest >> testC20WhenAMercenaryCardIsPlayedAndTheMercenaryHelpsTheShipInBattleThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 3 10 1 3 3 5 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).

	aDeckOfCards := {
		                MercenaryCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame throw: 'Mercenary Card' from: 'Player 1'  to: (Target ship: 'Player 3').
	aGame play.
	aGame play.
	aGame play.
	aGame play.
	
	self assert: (aGame positionOf: 'Player 1') equals: 4.
	self assert: (aGame positionOf: 'Player 2') equals: 1
]

{ #category : 'tests' }
GameTest >> testC21WhenAShipLandsOnTheSameSquareAsItsMercenaryAndDontBattleThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 2 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' ).

	aDeckOfCards := {
		                MercenaryCard withoutOwner.
		                SpeedCard withoutOwner.
		                MercenaryCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame play.
	aGame throw: 'Mercenary Card' from: 'Player 2' to: (Target ship: 'Player 1').
	aGame play.
	
	self assert: (aGame positionOf: 'Player 1') equals: 3.
	self assert: (aGame positionOf: 'Player 2') equals: 3
]

{ #category : 'tests' }
GameTest >> testC22WhenAMercenaryLandsOnTheSameSquareAsItsHirererAndDontBattleThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 2 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' ).

	aDeckOfCards := {
		                MercenaryCard withoutOwner.
		                SpeedCard withoutOwner.
		                MercenaryCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).
		
	aGame throw: 'Mercenary Card' from: 'Player 1' to: (Target ship: 'Player 2').
	aGame play.
	aGame play.
	
	self assert: (aGame positionOf: 'Player 1') equals: 3.
	self assert: (aGame positionOf: 'Player 2') equals: 3
]

{ #category : 'tests' }
GameTest >> testC23WhenAMercenaryBattlesAndTheHirererDoesNotHelpThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 4 4 2 1 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3').

	aDeckOfCards := {
		                MercenaryCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
							 SpeedCard withoutOwner.
		                SpeedCard withoutOwner. } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame throw: 'Mercenary Card' from: 'Player 1' to: (Target ship: 'Player 2').
	aGame play.
	aGame play.
	aGame play.
	
	self assert: (aGame shieldfOf: 'Player 1') equals: 3.
	self assert: (aGame shieldfOf: 'Player 2') equals: 2.

]

{ #category : 'tests' }
GameTest >> testC24WhenAShipHiresMoreThanOneMercenaryAndTheyHelpInBattleThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 9 7 3 2 1 1 1 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' 'Player 4' ).

	aDeckOfCards := {
		                MercenaryCard withoutOwner.
		                MercenaryCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame throw: 'Mercenary Card' from: 'Player 1' to: (Target ship: 'Player 2').
	aGame throw: 'Mercenary Card' from: 'Player 1' to: (Target ship: 'Player 3').
	aGame play.
	aGame play.
	aGame play.
	aGame play.

	self assert: (aGame shieldfOf: 'Player 4') equals: 2
]

{ #category : 'tests' }
GameTest >> testC25WhenAShipWithMercenariesLosesABattleAndAllBreakAShieldThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 9 7 3 4 1 1 1 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' 'Player 4' ).

	aDeckOfCards := {
		                MercenaryCard withoutOwner.
		                MercenaryCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame throw: 'Mercenary Card' from: 'Player 1' to: (Target ship: 'Player 2').
	aGame throw: 'Mercenary Card' from: 'Player 1' to: (Target ship: 'Player 3').
	aGame play.
	aGame play.
	aGame play.
	aGame play.

	self assert: (aGame shieldfOf: 'Player 1') equals: 2.
	self assert: (aGame shieldfOf: 'Player 2') equals: 2.
	self assert: (aGame shieldfOf: 'Player 3') equals: 2
]

{ #category : 'tests' }
GameTest >> testC26WhenAShipHiresAMercenaryAndItHasAlreadyBeenHiredThenItFails [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).

	aDeckOfCards := {
		                MercenaryCard withoutOwner.
		                MercenaryCard withoutOwner.
		                MercenaryCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame throw: 'Mercenary Card' from: 'Player 1' to: (Target ship: 'Player 3').
	aGame play.

	self
		should: [ aGame throw: 'Mercenary Card' from: 'Player 2' to: (Target ship: 'Player 3') ]
		raise: Error
		withMessageText: 'Ship has already been hired as mercenary'
]

{ #category : 'tests' }
GameTest >> testC27WhenAShipLandsOnHyperJumpAndAdvancesAccordingToLightYearRewardsThenValid [

	| aGame dice aSetOfSquares shipNames aBoard aDeck |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 1 1 1 )).

	aSetOfSquares := {
		                 EmptySquare new.
		                 (HyperJumpSquare withRewards: {
				                  (LightYear amount: 18).
				                  (LightYear amount: 12).
				                  (LightYear amount: 6) }).
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (LightYear amount: 30)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).
	aDeck := self deckForInitialDealOf: shipNames.


	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame play.
	aGame play.
	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 5.
	self assert: (aGame positionOf: 'Player 2') equals: 4.
	self assert: (aGame positionOf: 'Player 3') equals: 3
]

{ #category : 'tests' }
GameTest >> testC28WhenShipsBattleAndAPlayedAccelerationCardIncreasesTheDiceThrowThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 1 3 9 1 3 3 6 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' ).

	aDeckOfCards := {
		                MercenaryCard withoutOwner.
		                AccelerationCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame throw: 'Mercenary Card' from: 'Player 1'  to: (Target ship: 'Player 3').
	aGame throw: 'Acceleration Card' from: 'Player 1'. 
	aGame play.
	aGame play.
	aGame play.
	aGame play.
	
	self assert: (aGame positionOf: 'Player 1') equals: 5.
	self assert: (aGame positionOf: 'Player 2') equals: 1
]

{ #category : 'tests' }
GameTest >> testC29WhenARedoCardIsPlayedAfterARepeatCardAndTheLastSquareGetsRetriggeredTwiceThenValid [

	| aGame dice shipNames aBoard aDeckOfCards aSetOfSquares |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 1 9 1 )).
	aSetOfSquares := {
		                 EmptySquare new.
		                 EmptySquare new.
		                 (MoonWalkSquare withBackwardsPush: 2).
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new.
		                 EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: aSetOfSquares
		          withTotalDistanceOf: (Parsec amount: 15)
		          toBePlayedOnRolling: dice.
	shipNames := #( 'Player 1' 'Player 2' ).

	aDeckOfCards := {
		                RepeatCard withoutOwner.
		                RepeatCard withoutOwner.
		                RedoCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.

	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).


	aGame play.
	aGame play.
	aGame play.
	aGame
		throw: 'Repeat Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame throw: 'Redo Card' from: 'Player 2'  to:(Target ship:'Player 2').


	self assert: (aGame positionOf: 'Player 2') equals: 6
]

{ #category : 'tests' }
GameTest >> testC30WhenACancellationCardIsPlayedAndTheAccelerationCardIsDeactivatedThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 5 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' ).

	aDeckOfCards := {
		                AccelerationCard withoutOwner.
		                SpeedCard withoutOwner.
		                CancellationCard withoutOwner.
		                CancellationCard withoutOwner } asOrderedCollection.

	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame throw: 'Acceleration Card' from: 'Player 1'.
	aGame throw: 'Cancellation Card' from: 'Player 2' to: (Target ship: 'Player 1' whoPlayed: 'Acceleration Card').
	aGame play.
	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 4
]

{ #category : 'tests' }
GameTest >> testC31WhenACancellationCardIsPlayedForAMercenaryAndTheMercenaryNoLongerHelpsInBattleThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 3 5 6)).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' ).

	aDeckOfCards := {
		                MercenaryCard withoutOwner.
		                SpeedCard withoutOwner.
		                CancellationCard withoutOwner.
		                CancellationCard withoutOwner } asOrderedCollection.

	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame throw: 'Mercenary Card' from: 'Player 1' to: (Target ship:'Player 2').
	aGame throw: 'Cancellation Card' from: 'Player 2' to: (Target ship: 'Player 1' whoPlayed: 'Mercenary Card').
	aGame play.
	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 4
]

{ #category : 'tests' }
GameTest >> testC32WhenAShipUsesRedoCardAfterAMercenaryCardAndTwoShipsHelpInBattleThenValid [

	| aGame dice squareGenerator shipNames aBoard aBoardSize aDeckOfCards |
	aBoardSize := 10.
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 3 9 7 3 2 1 1 1 )).
	squareGenerator := SquareGenerator withOnlyEmptySquares.
	aBoard := Board
		          populatedBy: squareGenerator
		          anAmountOf: aBoardSize
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	shipNames := #( 'Player 1' 'Player 2' 'Player 3' 'Player 4' ).

	aDeckOfCards := {
		                MercenaryCard withoutOwner.
		                RedoCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner.
		                SpeedCard withoutOwner } asOrderedCollection.
	aGame := Game
		         gamePlayedBy: shipNames
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: (Deck withCards: aDeckOfCards).

	aGame throw: 'Mercenary Card' from: 'Player 1' to: (Target ship: 'Player 2').
	aGame throw: 'Redo Card' from: 'Player 1' to: (Target ship: 'Player 3').
	aGame play.
	aGame play.
	aGame play.
	aGame play.

	self assert: (aGame shieldfOf: 'Player 4') equals: 2
]

{ #category : 'tests' }
GameTest >> testD01WhenAShipLandsOnDrawCardSquareAndDrawsFromTheGameDeckThenValid [

	| aGame aDeck dice squares aBoard |
	dice := OrderedCollection new.
	dice add: (LoadedDie withSetNumbers: #( 2 )).

	squares := {
		           EmptySquare new.
		           EmptySquare new.
		           DrawCardSquare new.
		           EmptySquare new } asOrderedCollection.

	aBoard := Board
		          populatedOf: squares
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.

	aDeck := Deck withCards: {
			         SpeedCard new.
			         SpeedCard new.
			         AccelerationCard new }.

	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame play.

	self assert: aDeck numberOfRemainingCards equals: 0
]

{ #category : 'tests' }
GameTest >> testD02WhenAnInstantCardIsUsedAndReturnsToTheDeckAsTheSameCardThenValid [

	| aGame aDeck aBoard dice aCard |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #( 2 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          DrawCardSquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aCard := RepeatCard new.
	aDeck := Deck withCards: {
			         aCard.
			         SpeedCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.

	aGame
		throw: 'Repeat Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').

	self assert: aDeck draw identicalTo: aCard
]

{ #category : 'tests' }
GameTest >> testD03WhenAPermanentCardIsCancelledAndBothUsedCardsReturnToTheDeckThenValid [

	| aGame aDeck aBoard dice permanentCard cancellationCard recycledCards |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #( 2 )).
	aBoard := Board
		          populatedBy: SquareGenerator withOnlyEmptySquares
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	permanentCard := AccelerationCard new.
	cancellationCard := CancellationCard new.
	aDeck := Deck withCards: {
			         permanentCard.
			         cancellationCard }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.

	aGame throw: 'Acceleration Card' from: 'Player 1'.
	aGame
		throw: 'Cancellation Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1' whoPlayed: 'Acceleration Card').
	recycledCards := {
		                 aDeck draw.
		                 aDeck draw }.

	self assert:
		(recycledCards anySatisfy: [ :aCard | aCard == permanentCard ]).
	self assert:
		(recycledCards anySatisfy: [ :aCard | aCard == cancellationCard ])
]

{ #category : 'tests' }
GameTest >> testD04WhenAShipLandsOnDrawCardSquareAndTheDeckHasNoAvailableOrDiscardedCardsThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with:
		        (LoadedDie withSetNumbers: #( 2 4 4 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          DrawCardSquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         SpeedCard new.
			         SpeedCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 5
		         drawingFrom: aDeck.

	aGame play.

	self assert: (aGame cardsInHandOf: 'Player 1') size equals: 2
]

{ #category : 'tests' }
GameTest >> testD05WhenTheDeckReceivesADiscardAfterAnUnavailableDrawAndTheShipCanDrawAgainThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with:
		        (LoadedDie withSetNumbers: #( 2 4 4 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          DrawCardSquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         RepeatCard new.
			         SpeedCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 5
		         drawingFrom: aDeck.

	aGame play.
	aGame
		throw: 'Repeat Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame play.
	aGame play.

	self
		assert: (aGame cardsInHandOf: 'Player 1') asArray
		equals: #( 'Speed Card' 'Repeat Card' )
]

{ #category : 'tests' }
GameTest >> testD06WhenAPermanentCardIsActiveAndCannotBeDrawnFromTheDeckThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #( 1 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          DrawCardSquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         AccelerationCard new.
			         SpeedCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.

	aGame throw: 'Acceleration Card' from: 'Player 1'.
	aGame play.

	self
		assert: (aGame cardsInHandOf: 'Player 1') asArray
		equals: #( 'Speed Card' )
]

{ #category : 'tests' }
GameTest >> testD07WhenRedoRepeatsAPermanentEffectAndItsCancellationDoesNotIncreaseTheDeckCardCountThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #( 1 )).
	aBoard := Board
		          populatedBy: SquareGenerator withOnlyEmptySquares
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         AccelerationCard new.
			         RedoCard new.
			         CancellationCard new.
			         CancellationCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.

	aGame throw: 'Acceleration Card' from: 'Player 1'.
	aGame throw: 'Redo Card' from: 'Player 1'.
	aGame
		throw: 'Cancellation Card'
		from: 'Player 2'
		to: (Target ship: 'Player 1' whoPlayed: 'Acceleration Card').
	aGame
		throw: 'Cancellation Card'
		from: 'Player 2'
		to: (Target ship: 'Player 1' whoPlayed: 'Acceleration Card').
	4 timesRepeat: [ aDeck draw ].

	self deny: aDeck canDraw
]

{ #category : 'tests' }
GameTest >> testD08WhenRedoRepeatsAnInstantEffectAndOnlyThePlayedCardsReturnToTheDeckThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #( 1 )).
	aBoard := Board
		          populatedBy: SquareGenerator withOnlyEmptySquares
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         RepeatCard new.
			         RedoCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.

	aGame
		throw: 'Repeat Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame
		throw: 'Redo Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	2 timesRepeat: [ aDeck draw ].

	self deny: aDeck canDraw
]

{ #category : 'tests' }
GameTest >> testD09WhenAGameIsCreatedWithADeckTooSmallForTheInitialDealThenFails [

	| aBoard dice aDeck |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #( 1 )).
	aBoard := Board
		          populatedBy: SquareGenerator withOnlyEmptySquares
		          anAmountOf: 10
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         SpeedCard new.
			         SpeedCard new.
			         SpeedCard new }.

	self
		should: [
			Game
				gamePlayedBy: #( 'Player 1' 'Player 2' )
				on: aBoard
				toPlayFor: 3
				drawingFrom: aDeck ]
		raise: Error
		withMessageText:
		'The deck does not have enough cards for the game to start (At least two cards per ship are required)'
]

{ #category : 'tests' }
GameTest >> testD10WhenAShipPlaysDefendCardAndGetsAnotherShieldThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #(  )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DefendCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame
		throw: 'Defend Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').

	self assert: (aGame shieldfOf: 'Player 1') equals: 4
]

{ #category : 'tests' }
GameTest >> testD11WhenAShipPlaysDefendCardOnAnotherShipAndTheTargetGetsAnotherShieldThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #(  )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DefendCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame
		throw: 'Defend Card'
		from: 'Player 1'
		to: (Target ship: 'Player 2').

	self assert: (aGame shieldfOf: 'Player 2') equals: 4
]

{ #category : 'tests' }
GameTest >> testD12WhenAShipWithTwoShieldsPlaysDefendCardAndRecoversItsThirdShieldThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #( 1 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          HyperSpaceJumpSquare new.
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DefendCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.
	aGame play.

	aGame
		throw: 'Defend Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').

	self assert: (aGame shieldfOf: 'Player 1') equals: 3
]

{ #category : 'tests' }
GameTest >> testD13WhenADamagedShipPlaysDefendCardAndCanRechargeToFourShieldsThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #( 1 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          HyperSpaceJumpSquare new.
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DefendCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.
	aGame play.

	aGame
		throw: 'Defend Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').

	aGame skip.

	self assert: (aGame shieldfOf: 'Player 1') equals: 4
]

{ #category : 'tests' }
GameTest >> testD14WhenAShipPlaysDefendCardOnADamagedShipAndTheTargetGetsAnotherShieldThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #( 1 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          AtomicBombSquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DefendCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.
	aGame play.

	aGame
		throw: 'Defend Card'
		from: 'Player 1'
		to: (Target ship: 'Player 2').

	self assert: (aGame shieldfOf: 'Player 2') equals: 3
]

{ #category : 'tests' }
GameTest >> testD15WhenDefendCardIsPlayedOnAnotherDamagedShipAndItCanRechargeToFourShieldsThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #( 1 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          AtomicBombSquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DefendCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.
	aGame play.

	aGame
		throw: 'Defend Card'
		from: 'Player 1'
		to: (Target ship: 'Player 2').

	aGame skip.

	self assert: (aGame shieldfOf: 'Player 2') equals: 4
]

{ #category : 'tests' }
GameTest >> testD16WhenAShipRechargesAfterPlayingDefendCardAndRecoversFourShieldsThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #( 1 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          HyperSpaceJumpSquare new.
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DefendCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.

	aGame
		throw: 'Defend Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame play.
	aGame skip.

	self assert: (aGame shieldfOf: 'Player 1') equals: 4
]

{ #category : 'tests' }
GameTest >> testD17WhenAShipPlaysDefendCardOutsideItsTurnAndTheTargetGetsAnotherShieldThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #(  )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DummyCard new.
			         DummyCard new.
			         DefendCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame
		throw: 'Defend Card'
		from: 'Player 2'
		to: (Target ship: 'Player 1').

	self assert: (aGame shieldfOf: 'Player 1') equals: 4
]

{ #category : 'tests' }
GameTest >> testD18WhenAShipWithoutShieldsPlaysDefendCardAndGetsOneShieldThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with:
		        (LoadedDie withSetNumbers: #( 1 2 2 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          HyperSpaceJumpSquare new.
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DefendCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 5
		         drawingFrom: aDeck.
	3 timesRepeat: [ aGame play ].

	aGame
		throw: 'Defend Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').

	self assert: (aGame shieldfOf: 'Player 1') equals: 1
]

{ #category : 'tests' }
GameTest >> testD19WhenDefendCardIsUsedAndReturnsToTheDeckAsTheSameCardThenValid [

	| aGame aDeck aBoard dice aCard |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #(  )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aCard := DefendCard new.
	aDeck := Deck withCards: {
			         aCard.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.

	aGame
		throw: 'Defend Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').

	self assert: aDeck draw identicalTo: aCard
]

{ #category : 'tests' }
GameTest >> testD20WhenRedoRepeatsDefendCardAndTheTargetGetsAnotherShieldThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #(  )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DefendCard new.
			         DummyCard new.
			         RedoCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 2
		         drawingFrom: aDeck.
	aGame
		throw: 'Defend Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').

	aGame
		throw: 'Redo Card'
		from: 'Player 2'
		to: (Target ship: 'Player 2').

	self assert: (aGame shieldfOf: 'Player 2') equals: 4
]

{ #category : 'tests' }
GameTest >> testD21WhenAShipWithDoubleCardStartsABattleAndItsRollIsDoubledThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with:
		        (LoadedDie withSetNumbers: #( 1 1 3 5 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DoubleCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.
	aGame skip.
	aGame play.

	aGame
		throw: 'Double Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame play.

	self assert: (aGame shieldfOf: 'Player 2') equals: 2
]

{ #category : 'tests' }
GameTest >> testD22WhenAShipWithDoubleCardIsAttackedAndItsRollIsDoubledThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with:
		        (LoadedDie withSetNumbers: #( 1 1 5 3 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DoubleCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.

	aGame
		throw: 'Double Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame play.
	aGame play.

	self assert: (aGame shieldfOf: 'Player 2') equals: 2
]

{ #category : 'tests' }
GameTest >> testD23WhenAShipWithDoubleCardParticipatesAsAMercenaryAndItsRollIsDoubledThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with:
		        (LoadedDie withSetNumbers: #( 1 1 1 8 2 4 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         MercenaryCard new.
			         DoubleCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' 'Player 3' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.
	aGame skip.
	aGame skip.
	aGame play.
	aGame
		throw: 'Mercenary Card'
		from: 'Player 1'
		to: (Target ship: 'Player 3').

	aGame
		throw: 'Double Card'
		from: 'Player 1'
		to: (Target ship: 'Player 3').
	aGame play.
	aGame play.

	self assert: (aGame shieldfOf: 'Player 2') equals: 2
]

{ #category : 'tests' }
GameTest >> testD24WhenDoubleCardAffectsAMercenaryAndOnlyItsRollIsDoubledThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with:
		        (LoadedDie withSetNumbers: #( 1 1 10 4 2 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         MercenaryCard new.
			         DoubleCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' 'Player 3' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.
	aGame
		throw: 'Mercenary Card'
		from: 'Player 1'
		to: (Target ship: 'Player 3').

	aGame
		throw: 'Double Card'
		from: 'Player 1'
		to: (Target ship: 'Player 3').
	aGame play.
	aGame play.

	self assert: (aGame shieldfOf: 'Player 1') equals: 2
]

{ #category : 'tests' }
GameTest >> testD25WhenAShipWithDoubleCardMovesAndItsMovementRollIsUnchangedThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #( 2 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DoubleCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.

	aGame
		throw: 'Double Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame play.

	self assert: (aGame positionOf: 'Player 1') equals: 3
]

{ #category : 'tests' }
GameTest >> testD26WhenAShipUsesDoubleCardAndItsFollowingBattleRollIsNotDoubledThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with:
		        (LoadedDie withSetNumbers: #( 1 1 3 5 1 5 3 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DoubleCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.
	aGame skip.
	aGame play.

	aGame
		throw: 'Double Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame play.

	aGame play.

	self assert: (aGame shieldfOf: 'Player 1') equals: 2
]

{ #category : 'tests' }
GameTest >> testD27WhenDoubleCardTargetsAShipAndAnotherBattleDoesNotConsumeItsEffectThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with:
		        (LoadedDie withSetNumbers: #( 2 1 1 2 5 3 3 5 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DoubleCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' 'Player 3' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.

	aGame skip.
	aGame skip.
	aGame play.

	aGame
		throw: 'Double Card'
		from: 'Player 1'
		to: (Target ship: 'Player 3').
	aGame play.
	aGame play.
	aGame play.

	self assert: (aGame shieldfOf: 'Player 1') equals: 2
]

{ #category : 'tests' }
GameTest >> testD28WhenDoubleCardIsUsedAndReturnsToTheDeckAsTheSameCardThenValid [

	| aGame aDeck aBoard dice aCard |
	dice := OrderedCollection with: (LoadedDie withSetNumbers: #(  )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aCard := DoubleCard new.
	aDeck := Deck withCards: {
			         aCard.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.

	aGame
		throw: 'Double Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').

	self assert: aDeck draw identicalTo: aCard
]

{ #category : 'tests' }
GameTest >> testD29WhenRedoRepeatsDoubleCardAndTheTargetDoublesItsBattleRollThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with:
		        (LoadedDie withSetNumbers: #( 1 1 5 3 1 3 5 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DoubleCard new.
			         DummyCard new.
			         RedoCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.
	aGame
		throw: 'Double Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame play.
	aGame play.
	aGame skip.

	aGame
		throw: 'Redo Card'
		from: 'Player 2'
		to: (Target ship: 'Player 2').
	aGame play.

	self assert: (aGame shieldfOf: 'Player 1') equals: 2
]

{ #category : 'tests' }
GameTest >> testD30WhenAShipWithDoubleCardTiesABattleAndItsRollStaysDoubledUntilItEndsThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with:
		        (LoadedDie withSetNumbers: #( 1 1 3 6 2 3 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DoubleCard new.
			         DummyCard new.
			         DummyCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.
	aGame skip.
	aGame play.

	aGame
		throw: 'Double Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame play.

	self assert: (aGame shieldfOf: 'Player 2') equals: 2
]

{ #category : 'tests' }
GameTest >> testD31WhenDoubleCardAffectsAShipAndDoublesItsRollIncludingSpeedCardAndAccelerationCardThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with:
		        (LoadedDie withSetNumbers: #( 2 1 2 6 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         AccelerationCard new.
			         DoubleCard new.
			         SpeedCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.
	aGame throw: 'Acceleration Card' from: 'Player 1'.
	aGame
		throw: 'Double Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame skip.
	aGame
		throw: 'Speed Card'
		from: 'Player 2'
		to: (Target ship: 'Player 1').

	aGame play.
	aGame play.

	self assert: (aGame shieldfOf: 'Player 2') equals: 2
]

{ #category : 'tests' }
GameTest >> testD32WhenTwoDoubleCardsAffectAShipAndItsBattleRollIsMultipliedByFourThenValid [

	| aGame aDeck aBoard dice |
	dice := OrderedCollection with:
		        (LoadedDie withSetNumbers: #( 1 1 2 7 )).
	aBoard := Board
		          populatedOf: {
				          EmptySquare new.
				          EmptySquare new.
				          EmptySquare new } asOrderedCollection
		          withTotalDistanceOf: (Parsec amount: 50)
		          toBePlayedOnRolling: dice.
	aDeck := Deck withCards: {
			         DoubleCard new.
			         DoubleCard new.
			         DummyCard new.
			         DummyCard new }.
	aGame := Game
		         gamePlayedBy: #( 'Player 1' 'Player 2' )
		         on: aBoard
		         toPlayFor: 3
		         drawingFrom: aDeck.
	aGame skip.
	aGame play.

	aGame
		throw: 'Double Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame
		throw: 'Double Card'
		from: 'Player 1'
		to: (Target ship: 'Player 1').
	aGame play.

	self assert: (aGame shieldfOf: 'Player 2') equals: 2
]

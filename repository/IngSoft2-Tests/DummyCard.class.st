"
Carta de prueba usada para completar el reparto inicial en tests que no ejercitan efectos de cartas. A diferencia de NullCard, no representa ausencia de carta.
"
Class {
	#name : 'DummyCard',
	#superclass : 'Card',
	#category : 'IngSoft2-Tests-gameTest',
	#package : 'IngSoft2-Tests',
	#tag : 'gameTest'
}

{ #category : 'accessing' }
DummyCard >> name [

	^ 'Dummy Card'
]

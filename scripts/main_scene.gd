extends Node2D

var deck := Deck.new()

@onready var cardAmount: CardAmount = $CardAmount;
@onready var enemyPanel = $EnemyPanel;
@onready var buttonGrid = $GridButtonControl;

func _ready() -> void:
	deck.reset();
	cardAmount.setup(deck);

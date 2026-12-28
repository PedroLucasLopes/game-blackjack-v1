extends Control

var deck := Deck.new()

@onready var cardAmount: CardAmount = $MarginContainer/VInterfaceContainer/HInterfaceContainer/CardAmount;
@onready var dealerHandZone: HandZone = $MarginContainer/VInterfaceContainer/HInterfaceContainer/MarginHandContainer/VHandContainer/DealerHand;
@onready var playerHandZone: HandZone = $MarginContainer/VInterfaceContainer/HInterfaceContainer/MarginHandContainer/VHandContainer/PlayerHandZone;
@onready var gridButtonControl: GridButtonControl = $MarginContainer/VInterfaceContainer/GridButtonControl;
@onready var roundController: RoundController = $RoundController;

func _ready() -> void:
	deck.reset();
	cardAmount.setup(deck);
	
	roundController.setup(deck, cardAmount, playerHandZone, dealerHandZone);
	roundController.stateChanged.connect(_onStateChanged);
	roundController.roundEnded.connect(_onRoundEnded);
	gridButtonControl.hitRequested.connect(roundController.hit);
	gridButtonControl.standRequested.connect(roundController.stand);
	
	await get_tree().process_frame;
	roundController.startRound();

func _onStateChanged(state: GlobalTypes.State) -> void:
	gridButtonControl.setEnabled(state == GlobalTypes.State.PLAYER_TURN);

func _onRoundEnded(result: GlobalTypes.Result) -> void:
	print("%s | player %d x %d dealer" % [
		GlobalTypes.Result.find_key(result),
		roundController.player.hand.total(),
		roundController.dealer.hand.total(),
	]);

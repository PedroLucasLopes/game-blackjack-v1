class_name RoundController extends Node

signal stateChanged(state: GlobalTypes.State);
signal roundEnded(result: GlobalTypes.Result);

@export var dealInterval := 0.15;
@export var dealerStandsAt := 17;

var state := GlobalTypes.State.IDLE;
var player: Seat;
var dealer: Seat;

var _deck: Deck;
var _pile: Node2D;

func setup(deck: Deck, pile: Node2D, playerZone: HandZone, dealerZone: HandZone) -> void:
	_deck = deck;
	_pile = pile;
	player = Seat.new(playerZone);
	dealer = Seat.new(dealerZone);

func startRound() -> void:
	if state != GlobalTypes.State.IDLE and state != GlobalTypes.State.ROUND_END:
		return;
	
	_setState(GlobalTypes.State.DEALING);
	player.clear();
	dealer.clear();
	
	var dealOrder := [
		[player, true],
		[dealer, true],
		[player, true],
		[dealer, false]
	];
	
	var lastCard: CardView;
	for step in dealOrder:
		lastCard = _giveCard(step[0], step[1]);
		await get_tree().create_timer(dealInterval).timeout;
	if lastCard:
		await lastCard.waitArrival();
	
	_continuePlayerTurn();

func _giveCard(seat: Seat, faceUp: bool) -> CardView:
	var data := _deck.draw();
	if data == null:
		push_warning("Empty Deck");
		return null;
	seat.hand.add(data, faceUp);
	var card := seat.zone.receive(data, _pile.global_position);
	if faceUp:
		card.reveal();
	return card;
	
func hit() -> void:
	if state != GlobalTypes.State.PLAYER_TURN:
		return;
	
	_setState(GlobalTypes.State.DEALING);
	var card := _giveCard(player, true);
	
	if card:
		await card.waitArrival();
	_continuePlayerTurn();
	
func stand() -> void:
	if state != GlobalTypes.State.PLAYER_TURN:
		return;
	_dealerTurn();
	
func _continuePlayerTurn() -> void:
	if player.hand.total() >= Hand.LIMIT:
		_dealerTurn();
	else:
		_setState(GlobalTypes.State.PLAYER_TURN);

func _dealerTurn() -> void:
	_setState(GlobalTypes.State.DEALER_TURN);
	dealer.hand.revealAll();
	await dealer.zone.revealAll();
	
	var dealerPlays := not player.hand.isBust() and not player.hand.isNatural();
	while dealerPlays and _dealerWantsCard():
		var card := _giveCard(dealer, true);
		if card == null:
			break;
		await card.waitArrival();
	
	_setState(GlobalTypes.State.ROUND_END);
	roundEnded.emit(_resolve());

func _dealerWantsCard() -> bool:
	return dealer.hand.total() < dealerStandsAt;

func _resolve() -> GlobalTypes.Result:
	var playerHand := player.hand;
	var dealerHand := dealer.hand;
	
	if playerHand.isBust():
		return GlobalTypes.Result.DEALER_WIN;
	if dealerHand.isBust():
		return GlobalTypes.Result.PLAYER_WIN;
	if playerHand.isNatural() != dealerHand.isNatural():
		return GlobalTypes.Result.PLAYER_WIN if playerHand.isNatural() else GlobalTypes.Result.DEALER_WIN;
	if playerHand.total() == dealerHand.total():
		return GlobalTypes.Result.PUSH;
	return GlobalTypes.Result.PLAYER_WIN if playerHand.total() > dealerHand.total() else GlobalTypes.Result.DEALER_WIN;

func _setState(newState: GlobalTypes.State) -> void:
	state = newState;
	stateChanged.emit(state);

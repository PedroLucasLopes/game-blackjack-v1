class_name HandZone extends Control

@export var card: PackedScene;
@export var gap := 4.0;
@export var moveTime := 0.35;

var _cards: Array[CardView] = [];

func _ready() -> void:
	resized.connect(_layout);
	
func receive(cardData: CardData, fromCenter: Vector2) -> CardView:
	var cardView: CardView = card.instantiate();
	cardView.setup(cardData);
	add_child(cardView);
	cardView.global_position = fromCenter - GlobalTypes.CARD_SIZE / 2;
	_cards.append(cardView);
	_layout();
	return cardView;

func revealAll() -> void:
	for cardView in _cards:
		await cardView.reveal();

func clear() -> void:
	for cardView in _cards:
		cardView.queue_free();
	_cards.clear();

func _layout() -> void:
	var count := _cards.size();
	if count == 0:
		return;
	
	var step := GlobalTypes.CARD_SIZE.x + gap;
	if count > 1:
		step = minf(step, (size.x - GlobalTypes.CARD_SIZE.x) / (count - 1));
	
	var totalWidth := GlobalTypes.CARD_SIZE.x + step * (count - 1);
	var start := Vector2(size.x - totalWidth, size.y - GlobalTypes.CARD_SIZE.y) / 2;
	
	for i in count:
		var target := start + Vector2(step * i, 0);
		_cards[i].moveTo(target.round(), moveTime);

class_name CardAmount extends Node2D

@onready var cardStack: Sprite2D = $CardStack;
@onready var totalCards: RichTextLabel = $TotalCards;

var deck: Deck;

func _ready() -> void:
	totalCards.add_theme_font_size_override("normal_font_size", 12);
	totalCards.position = Vector2(-120, 33);
	totalCards.modulate = Color.WHITE;
	cardStack.scale = Vector2(1.2, 1.2);

func setup(deckCards: Deck) -> void:
	deck = deckCards;
	deck.changed.connect(refresh);
	refresh();

func refresh() -> void:
	cardStack.visible = deck.remaining() > 0;
	totalCards.text = "%d/%d" % [deck.remaining(), deck.total()];

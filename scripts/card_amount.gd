class_name CardAmount extends Node2D

@export var Card:PackedScene;
@export var CardBack:CompressedTexture2D;
@export var spacing:float = 1.3;

@onready var cardStack: Node2D = get_node("CardStack");
@onready var totalCards: RichTextLabel = get_node("TotalCards");

var cards:Array[Dictionary] = [];
var drawnCards:int;

func _ready() -> void:
	startDeck();

func startDeck() -> void:
	cards.clear();
	createDeck();
	drawnCards = len(cards);
	totalCards.add_theme_font_size_override("normal_font_size", 10);
	totalCards.position = Vector2(-120, 25);
	totalCards.modulate = Color.WHITE;
	updateTotalCards();
	renderDeck();

func createDeck() -> Array[Dictionary]:
	for suit in GlobalTypes.Suit.values():
		for rank in GlobalTypes.Rank.values():
			var cardData: Dictionary[String, int] = {
				"suit": suit,
				"rank": rank
			};
			cards.append(cardData);

	cards.shuffle();
	return cards;

func renderDeck() -> void:
	for i in range(cards.size()):
		var cardDictionary = cards[i];
		instantiateCard(cardDictionary);

func instantiateCard(cardDictionary: Dictionary) -> Node:
		var newCard: Node = Card.instantiate();
		var cardDescriptionComponent: Node = newCard.get_node("CardDescriptionComponent") as CardDescriptionComponent;
		var cardSprite: Sprite2D = newCard.get_node("Card") as Sprite2D;
		cardDescriptionComponent.CardSuit = cardDictionary["suit"] as GlobalTypes.Suit;
		cardDescriptionComponent.CardValue = cardDictionary["rank"] as GlobalTypes.Rank;
		cardSprite.texture = CardBack;

		cardStack.add_child(newCard);
		return newCard;

func addCardToStack(card: Dictionary) -> void:
	cards.append(card);
	drawnCards = len(cards);
	instantiateCard(card);
	updateTotalCards();

func updateTotalCards() -> void:
	totalCards.text = str(drawnCards) + "/" + str(len(cards));
	
#func removeCardFromStack(card: Dictionary) -> void:
#	cards.erase(card);

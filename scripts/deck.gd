class_name Deck extends RefCounted

signal changed;

var _cards: Array[CardData] = [];
var _drawn: Array[CardData] = [];

func reset() -> void:
	_cards.clear();
	_drawn.clear();
	
	for suit in GlobalTypes.Suit.values():
		for rank in GlobalTypes.Rank.values():
			_cards.append(CardData.new(suit, rank));
	_cards.shuffle();
	changed.emit();
	
func peek() -> CardData:
	return null if _cards.is_empty() else _cards.front();
	
func draw() -> CardData:
	if _cards.is_empty():
		return null;
	var card: CardData = _cards.pop_front();
	_drawn.append(card);
	changed.emit();
	return card;

func addToTop(card: CardData) -> void:
	_drawn.erase(card);
	_cards.insert(0, card);
	changed.emit();

func addToBottom(card: CardData) -> void:
	_drawn.erase(card);
	_cards.append(card);
	changed.emit();

func shuffle() -> void:
	_cards.shuffle();
	changed.emit();

func remaining() -> int:
	return _cards.size();

func drawnCount() -> int:
	return _drawn.size();
	
func total() -> int:
	return _cards.size() + _drawn.size();

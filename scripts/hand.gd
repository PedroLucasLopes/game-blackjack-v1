class_name Hand extends RefCounted

signal changed;

const LIMIT := 21;

var _cards: Array[CardData] = [];
var _hidden: Array[CardData] = [];

func add(card: CardData, faceUp: bool) -> void:
	_cards.append(card);
	if not faceUp:
		_hidden.append(card);
	changed.emit();

func revealAll() -> void:
	_hidden.clear();
	changed.emit();

func clear() -> void:
	_cards.clear();
	_hidden.clear();
	changed.emit();

func cards() -> Array[CardData]:
	return _cards.duplicate();

func total() -> int:
	return _score(_cards);

func visibleTotal() -> int:
	return _score(_cards.filter(func(card): return card not in _hidden));

func isBust() -> bool:
	return total() > LIMIT;
	
func isNatural() -> bool:
	return _cards.size() == 2 and total() == LIMIT;

func cardValue(card: CardData) -> int:
	return mini(card.rank, 10);

func _score(list: Array[CardData]) -> int:
	var sum := 0;
	var hasAce := false;
	
	for card in list:
		sum += cardValue(card);
		if card.rank == GlobalTypes.Rank.ACE:
			hasAce = true;
		
	if hasAce and sum + 10 <= LIMIT:
		sum += 10;
	return sum;

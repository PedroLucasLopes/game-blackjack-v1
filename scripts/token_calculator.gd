class_name TokenCalculator extends RefCounted

static var _values: Array[int] = _sortedValues();

static func split(amount: int) -> Dictionary[int, int]:
	var result: Dictionary[int, int] = {};
	var remaining := amount;

	for value in _values:
		if remaining <= 0:
			break;

		@warning_ignore("integer_division")
		var count := remaining / value;
		if count > 0:
			result[value] = count;
			remaining %= value;

	return result;

static func _sortedValues() -> Array[int]:
	var values: Array[int] = [];
	values.assign(GlobalTypes.Token.values());
	values.sort();
	values.reverse();
	return values;

static func distribute(amount: int, reserve := 8) -> Dictionary[int, int]:
	var counts: Dictionary[int, int] = {};
	var remaining := amount;
	
	for i in range(_values.size() - 1, -1, -1):
		var value := _values[i];
		@warning_ignore("integer_division")
		var count := mini(reserve, remaining / 2 / value);
		counts[value] = count;
		remaining -= count * value;
	
	var rest := split(remaining);
	var result: Dictionary[int, int] = {};
	for value in _values:
		var total: int = counts[value] + rest.get(value, 0);
		if total > 0:
			result[value] = total;
		
	return result;

class_name TokenTextures extends RefCounted

const FILE_PATH := "res://assets/chips/%s.png";

static var _cache: Dictionary[int, Texture2D] = {};

static func get_texture(value: int) -> Texture2D:
	if not _cache.has(value):
		var key: String = GlobalTypes.Token.find_key(value);
		_cache[value] = load(FILE_PATH % key.to_lower());
	return _cache[value];

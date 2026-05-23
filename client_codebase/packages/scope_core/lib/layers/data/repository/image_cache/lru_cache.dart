import 'dart:collection';

class LruCache<K, V> {
  LruCache(this.capacity) {
    if (capacity <= 0) {
      throw ArgumentError('Capacity must be greater than 0');
    }
  }
  final int capacity;
  final LinkedHashMap<K, V> _cache = LinkedHashMap<K, V>();

  // Touches the entry so it moves to the end.
  V? get(K key) {
    if (!_cache.containsKey(key)) {
      return null;
    }

    final value = _cache.remove(key) as V;
    _cache[key] = value;
    return value;
  }

  void put(K key, V value) {
    if (_cache.containsKey(key)) {
      _cache.remove(key);
    }

    _cache[key] = value;

    if (_cache.length > capacity) {
      _cache.remove(_cache.keys.first);
    }
  }

  bool containsKey(K key) => _cache.containsKey(key);

  void clear() => _cache.clear();

  int get length => _cache.length;

  bool get isEmpty => _cache.isEmpty;
}

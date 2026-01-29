import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:equatable/equatable.dart';

class CachedImageColor extends Equatable {
  factory CachedImageColor.fromJson(Map<String, dynamic> json) {
    return CachedImageColor(
      imageUrl: json['imageUrl'] as String,
      colorValue: json['colorValue'] as int,
      cachedAt: DateTime.parse(json['cachedAt'] as String),
    );
  }

  const CachedImageColor({
    required this.imageUrl,
    required this.colorValue,
    required this.cachedAt,
  });

  final String imageUrl;
  final int colorValue;
  final DateTime cachedAt;

  Map<String, dynamic> toJson() => {
    'imageUrl': imageUrl,
    'colorValue': colorValue,
    'cachedAt': cachedAt.toIso8601String(),
  };

  String toJsonString() => jsonEncode(toJson());

  static CachedImageColor? fromJsonString(String jsonString) {
    try {
      return CachedImageColor.fromJson(
        jsonDecode(jsonString) as Map<String, dynamic>,
      );
    } catch (_) {
      return null;
    }
  }

  bool isExpired(Duration maxAge) {
    return DateTime.now().difference(cachedAt) > maxAge;
  }

  @override
  List<Object?> get props => [imageUrl, colorValue, cachedAt];
}

class CachedImageColorList {
  const CachedImageColorList(this._items);

  factory CachedImageColorList.fromJsonString(String? jsonString) {
    if (jsonString == null || jsonString.isEmpty) {
      return const CachedImageColorList([]);
    }
    try {
      final List<dynamic> jsonList = jsonDecode(jsonString) as List<dynamic>;
      final items = jsonList
          .map((e) => CachedImageColor.fromJson(e as Map<String, dynamic>))
          .toList();
      return CachedImageColorList(items);
    } catch (_) {
      return const CachedImageColorList([]);
    }
  }

  final List<CachedImageColor> _items;

  String toJsonString() => jsonEncode(_items.map((e) => e.toJson()).toList());

  CachedImageColor? findByUrl(String imageUrl) =>
      _items.firstWhereOrNull((item) => item.imageUrl == imageUrl);

  CachedImageColorList addOrUpdate(CachedImageColor newItem) {
    final updatedItems =
        _items.where((item) => item.imageUrl != newItem.imageUrl).toList()
          ..add(newItem);
    return CachedImageColorList(updatedItems);
  }

  CachedImageColorList removeExpired(Duration maxAge) {
    final validItems = _items.where((item) => !item.isExpired(maxAge)).toList();
    return CachedImageColorList(validItems);
  }
}

// lib/data/model/preference.dart

class Preference {
  /// 예: category = '음식', name = '와사비', type = 'like' or 'dislike'
  final String id;
  final String category;
  final String name;
  final String type; // 'like' or 'dislike'

  const Preference({
    required this.id,
    required this.category,
    required this.name,
    required this.type,
  });

  /// 예전(json) 데이터와의 호환을 위한 fromJson
  factory Preference.fromJson(Map<String, dynamic> json) {
    // 1) type 결정
    //    - 새 구조: type 필드 그대로 사용
    //    - 옛 구조: isLiked(bool)만 있을 때
    final bool? oldIsLiked = json['isLiked'] as bool?;
    final String resolvedType =
        (json['type'] as String?) ??
        ((oldIsLiked ?? true) ? 'like' : 'dislike');

    // 2) name 결정
    //    - 새 구조: name
    //    - 옛 구조: item
    final String resolvedName =
        (json['name'] as String?) ?? (json['item'] as String? ?? '');

    return Preference(
      // 구데이터에는 id가 없어서, 없으면 지금 시간 기반 id 생성
      id:
          (json['id'] as String?) ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      category: (json['category'] as String?) ?? '기타',
      name: resolvedName,
      type: resolvedType,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'category': category,
    'name': name,
    'type': type,
  };

  /// 편의 getter
  bool get isLiked => type == 'like';
  bool get isDisliked => type == 'dislike';

  Preference copyWith({
    String? id,
    String? category,
    String? name,
    String? type,
  }) {
    return Preference(
      id: id ?? this.id,
      category: category ?? this.category,
      name: name ?? this.name,
      type: type ?? this.type,
    );
  }
}

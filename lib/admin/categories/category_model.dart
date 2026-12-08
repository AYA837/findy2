class CategoryModel {
  const CategoryModel({
    required this.categoryId,
    required this.communityId,
    required this.name,
    required this.isActive,
    required this.sortOrder,
    required this.createdBy,
    required this.createdAt,
  });

  final Object categoryId;
  final Object? communityId;
  final String name;
  final bool isActive;
  final int? sortOrder;
  final Object? createdBy;
  final DateTime? createdAt;

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    final createdAt = json['created_at'];
    final sortOrder = json['sort_order'];

    return CategoryModel(
      categoryId: json['category_id'] as Object,
      communityId: json['community_id'] as Object?,
      name: json['name'] as String,
      isActive: json['is_active'] as bool,
      sortOrder: sortOrder == null ? null : (sortOrder as num).toInt(),
      createdBy: json['created_by'] as Object?,
      createdAt: createdAt == null ? null : DateTime.parse(createdAt as String),
    );
  }
}

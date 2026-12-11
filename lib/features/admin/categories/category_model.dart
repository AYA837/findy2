class CategoryModel {
  const CategoryModel({
    required this.id,
    required this.communityId,
    required this.name,
    required this.isActive,
    required this.sortOrder,
    required this.createdBy,
    required this.createdAt,
  });

  final String id;
  final String? communityId;
  final String name;
  final bool isActive;
  final int sortOrder;
  final String? createdBy;
  final DateTime createdAt;

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];
    final isActive = json['is_active'];
    final sortOrder = json['sort_order'];
    final createdAt = json['created_at'];
    final communityId = json['community_id'];
    final createdBy = json['created_by'];

    if (id is! String ||
        name is! String ||
        isActive is! bool ||
        sortOrder is! num ||
        createdAt is! String ||
        (communityId != null && communityId is! String) ||
        (createdBy != null && createdBy is! String)) {
      throw const FormatException(
        'Invalid category data returned by Supabase.',
      );
    }

    return CategoryModel(
      id: id,
      communityId: communityId is String ? communityId : null,
      name: name,
      isActive: isActive,
      sortOrder: sortOrder.toInt(),
      createdBy: createdBy is String ? createdBy : null,
      createdAt: DateTime.parse(createdAt),
    );
  }
}

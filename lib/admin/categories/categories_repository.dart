import 'package:supabase_flutter/supabase_flutter.dart';

import 'category_model.dart';

class CategoriesRepository {
  const CategoriesRepository(this._client);

  final SupabaseClient _client;

  Future<List<CategoryModel>> fetchCategories({
    required Object? communityId,
  }) async {
    final List<Map<String, dynamic>> rows;
    if (communityId == null) {
      rows = await _client
          .from('item_categories')
          .select()
          .isFilter('community_id', null)
          .order('sort_order')
          .order('name');
    } else {
      rows = await _client
          .from('item_categories')
          .select()
          .eq('community_id', communityId)
          .order('sort_order')
          .order('name');
    }

    return rows.map(CategoryModel.fromJson).toList(growable: false);
  }

  Future<void> addCategory({
    required String name,
    required Object? communityId,
  }) async {
    final values = <String, Object?>{
      'name': name,
      'community_id': communityId,
      'is_active': true,
    };
    final userId = _client.auth.currentUser?.id;
    if (userId != null) values['created_by'] = userId;

    await _client.from('item_categories').insert(values);
  }

  Future<void> renameCategory({
    required Object categoryId,
    required Object? communityId,
    required String name,
  }) {
    return _updateCategory(
      categoryId: categoryId,
      communityId: communityId,
      values: {'name': name},
    );
  }

  Future<void> setCategoryActive({
    required Object categoryId,
    required Object? communityId,
    required bool isActive,
  }) {
    return _updateCategory(
      categoryId: categoryId,
      communityId: communityId,
      values: {'is_active': isActive},
    );
  }

  Future<void> _updateCategory({
    required Object categoryId,
    required Object? communityId,
    required Map<String, Object?> values,
  }) async {
    final List<Map<String, dynamic>> updated;
    if (communityId == null) {
      updated = await _client
          .from('item_categories')
          .update(values)
          .eq('category_id', categoryId)
          .isFilter('community_id', null)
          .select('category_id');
    } else {
      updated = await _client
          .from('item_categories')
          .update(values)
          .eq('category_id', categoryId)
          .eq('community_id', communityId)
          .select('category_id');
    }

    if (updated.isEmpty) {
      throw StateError('Category not found or not available for this scope.');
    }
  }
}

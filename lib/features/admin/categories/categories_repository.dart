import 'dart:async';

import 'package:http/http.dart' show ClientException;
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:hello_ensia/core/config/supabase_config.dart';
import 'package:hello_ensia/features/admin/categories/category_model.dart';

enum CategoriesRepositoryFailure {
  duplicate,
  permissionDenied,
  notFound,
  network,
  invalidData,
  database,
}

class CategoriesRepositoryException implements Exception {
  const CategoriesRepositoryException(this.failure, this.cause);

  final CategoriesRepositoryFailure failure;
  final Object cause;

  @override
  String toString() => 'Category operation failed: $failure';
}

class CategoriesRepository {
  CategoriesRepository({SupabaseClient? client})
    : _client = client ?? SupabaseConfig.client;

  final SupabaseClient _client;

  Future<List<CategoryModel>> fetchCategories() {
    return _execute(() async {
      final rows = await _client
          .from('item_categories')
          .select()
          .isFilter('community_id', null)
          .order('sort_order')
          .order('name');

      return rows
          .map((row) => CategoryModel.fromJson(row))
          .toList(growable: false);
    });
  }

  Future<CategoryModel> createCategory(String name) {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw CategoriesRepositoryException(
        CategoriesRepositoryFailure.invalidData,
        ArgumentError.value(name, 'name', 'Category name cannot be empty.'),
      );
    }

    return _execute(() async {
      final row = await _client
          .from('item_categories')
          .insert({
            'name': trimmedName,
            'community_id': null,
            'created_by': _client.auth.currentUser?.id,
          })
          .select()
          .single();

      return CategoryModel.fromJson(row);
    });
  }

  Future<CategoryModel> renameCategory(String id, String name) {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw CategoriesRepositoryException(
        CategoriesRepositoryFailure.invalidData,
        ArgumentError.value(name, 'name', 'Category name cannot be empty.'),
      );
    }

    return _execute(() async {
      final row = await _client
          .from('item_categories')
          .update({'name': trimmedName})
          .eq('id', id)
          .select()
          .maybeSingle();

      if (row == null) {
        throw CategoriesRepositoryException(
          CategoriesRepositoryFailure.permissionDenied,
          StateError('The category is unavailable or cannot be modified.'),
        );
      }

      return CategoryModel.fromJson(row);
    });
  }

  Future<CategoryModel> setCategoryActive(String id, bool isActive) {
    return _execute(() async {
      final row = await _client
          .from('item_categories')
          .update({'is_active': isActive})
          .eq('id', id)
          .select()
          .maybeSingle();

      if (row == null) {
        throw CategoriesRepositoryException(
          CategoriesRepositoryFailure.permissionDenied,
          StateError('The category is unavailable or cannot be modified.'),
        );
      }

      return CategoryModel.fromJson(row);
    });
  }

  Future<void> deleteCategory(String id) {
    return _execute(() async {
      final row = await _client
          .from('item_categories')
          .delete()
          .eq('id', id)
          .select('id')
          .maybeSingle();

      if (row == null) {
        throw CategoriesRepositoryException(
          CategoriesRepositoryFailure.permissionDenied,
          StateError('The category is unavailable or cannot be deleted.'),
        );
      }
    });
  }

  Future<T> _execute<T>(Future<T> Function() operation) async {
    try {
      return await operation();
    } on CategoriesRepositoryException {
      rethrow;
    } on PostgrestException catch (error) {
      throw CategoriesRepositoryException(
        _failureFor(error),
        error,
      );
    } on ClientException catch (error) {
      throw CategoriesRepositoryException(
        CategoriesRepositoryFailure.network,
        error,
      );
    } on TimeoutException catch (error) {
      throw CategoriesRepositoryException(
        CategoriesRepositoryFailure.network,
        error,
      );
    } on FormatException catch (error) {
      throw CategoriesRepositoryException(
        CategoriesRepositoryFailure.invalidData,
        error,
      );
    }
  }

  CategoriesRepositoryFailure _failureFor(PostgrestException error) {
    final message = error.message.toLowerCase();
    if (error.code == '23505' ||
        message.contains('duplicate key') ||
        message.contains('unique constraint')) {
      return CategoriesRepositoryFailure.duplicate;
    }
    if (error.code == '42501' ||
        message.contains('permission denied') ||
        message.contains('row-level security')) {
      return CategoriesRepositoryFailure.permissionDenied;
    }
    if (error.code == 'PGRST116') {
      return CategoriesRepositoryFailure.notFound;
    }
    return CategoriesRepositoryFailure.database;
  }
}

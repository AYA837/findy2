import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hello_ensia/features/admin/categories/category_model.dart';
import 'package:hello_ensia/features/admin/categories/categories_repository.dart';
import 'package:hello_ensia/features/admin/categories/categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._repository) : super(CategoriesState());

  final CategoriesRepository _repository;
  bool _isLoading = false;
  bool _isWorking = false;

  Future<void> loadCategories() async {
    if (_isLoading || _isWorking) return;

    _isLoading = true;
    emit(
      state.copyWith(
        status: CategoriesStatus.loading,
        clearLoadFailure: true,
        clearOperationFailure: true,
        clearSuccess: true,
      ),
    );

    try {
      final categories = await _repository.fetchCategories();
      emit(
        state.copyWith(
          status: categories.isEmpty
              ? CategoriesStatus.empty
              : CategoriesStatus.loaded,
          categories: categories,
          clearLoadFailure: true,
        ),
      );
    } on CategoriesRepositoryException catch (error) {
      emit(
        state.copyWith(
          status: CategoriesStatus.error,
          loadFailure: error.failure,
        ),
      );
    } finally {
      _isLoading = false;
    }
  }

  Future<void> refreshCategories() => loadCategories();

  Future<void> createCategory(String name) {
    return _performOperation(CategoriesOperationSuccess.created, () async {
      final category = await _repository.createCategory(name);
      return _sortCategories([...state.categories, category]);
    });
  }

  Future<void> renameCategory(String id, String name) {
    return _performOperation(CategoriesOperationSuccess.updated, () async {
      final updated = await _repository.renameCategory(id, name);
      return _sortCategories([
        for (final category in state.categories)
          if (category.id == id) updated else category,
      ]);
    });
  }

  Future<void> setCategoryActive(String id, bool isActive) {
    return _performOperation(
      CategoriesOperationSuccess.statusChanged,
      () async {
        final updated = await _repository.setCategoryActive(id, isActive);
        return _sortCategories([
          for (final category in state.categories)
            if (category.id == id) updated else category,
        ]);
      },
    );
  }

  Future<void> deleteCategory(String id) {
    return _performOperation(CategoriesOperationSuccess.deleted, () async {
      await _repository.deleteCategory(id);
      return state.categories.where((category) => category.id != id).toList();
    });
  }

  Future<void> _performOperation(
    CategoriesOperationSuccess success,
    Future<List<CategoryModel>> Function() operation,
  ) async {
    if (_isWorking || _isLoading) return;

    _isWorking = true;
    emit(
      state.copyWith(
        isWorking: true,
        clearOperationFailure: true,
        clearSuccess: true,
      ),
    );

    try {
      final categories = await operation();
      emit(
        state.copyWith(
          categories: categories,
          status: categories.isEmpty
              ? CategoriesStatus.empty
              : CategoriesStatus.loaded,
          isWorking: false,
          clearLoadFailure: true,
          clearOperationFailure: true,
          success: success,
        ),
      );
    } on CategoriesRepositoryException catch (error) {
      emit(state.copyWith(isWorking: false, operationFailure: error.failure));
    } finally {
      _isWorking = false;
      if (!isClosed && state.isWorking) {
        emit(state.copyWith(isWorking: false));
      }
    }
  }

  void clearFeedback() {
    emit(state.copyWith(clearOperationFailure: true, clearSuccess: true));
  }

  List<CategoryModel> _sortCategories(Iterable<CategoryModel> categories) {
    return categories.toList()..sort((a, b) {
      final order = a.sortOrder.compareTo(b.sortOrder);
      return order == 0 ? a.name.compareTo(b.name) : order;
    });
  }
}

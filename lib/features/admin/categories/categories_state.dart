import 'package:hello_ensia/features/admin/categories/category_model.dart';
import 'package:hello_ensia/features/admin/categories/categories_repository.dart';

enum CategoriesStatus { initial, loading, loaded, empty, error }

enum CategoriesOperationSuccess { created, updated, deleted, statusChanged }

class CategoriesState {
  CategoriesState({
    this.status = CategoriesStatus.initial,
    List<CategoryModel> categories = const [],
    this.isWorking = false,
    this.loadFailure,
    this.operationFailure,
    this.success,
  }) : categories = List.unmodifiable(categories);

  final CategoriesStatus status;
  final List<CategoryModel> categories;
  final bool isWorking;
  final CategoriesRepositoryFailure? loadFailure;
  final CategoriesRepositoryFailure? operationFailure;
  final CategoriesOperationSuccess? success;

  CategoriesState copyWith({
    CategoriesStatus? status,
    List<CategoryModel>? categories,
    bool? isWorking,
    CategoriesRepositoryFailure? loadFailure,
    bool clearLoadFailure = false,
    CategoriesRepositoryFailure? operationFailure,
    bool clearOperationFailure = false,
    CategoriesOperationSuccess? success,
    bool clearSuccess = false,
  }) {
    return CategoriesState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      isWorking: isWorking ?? this.isWorking,
      loadFailure: clearLoadFailure ? null : loadFailure ?? this.loadFailure,
      operationFailure: clearOperationFailure
          ? null
          : operationFailure ?? this.operationFailure,
      success: clearSuccess ? null : success ?? this.success,
    );
  }
}

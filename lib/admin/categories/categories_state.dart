import 'category_model.dart';

sealed class CategoriesState {
  const CategoriesState();
}

final class CategoriesInitial extends CategoriesState {
  const CategoriesInitial();
}

final class CategoriesLoading extends CategoriesState {
  const CategoriesLoading();
}

final class CategoriesLoaded extends CategoriesState {
  const CategoriesLoaded(this.categories);

  final List<CategoryModel> categories;
}

final class CategoriesEmpty extends CategoriesState {
  const CategoriesEmpty();
}

final class CategoriesError extends CategoriesState {
  const CategoriesError(this.message);

  final String message;
}

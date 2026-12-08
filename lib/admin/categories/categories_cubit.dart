import 'package:flutter_bloc/flutter_bloc.dart';

import 'categories_repository.dart';
import 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit({required this.repository, required this.communityId})
    : super(const CategoriesInitial());

  final CategoriesRepository repository;
  final Object? communityId;

  Future<void> fetchCategories() async {
    emit(const CategoriesLoading());
    try {
      final categories = await repository.fetchCategories(
        communityId: communityId,
      );
      if (categories.isEmpty) {
        emit(const CategoriesEmpty());
      } else {
        emit(CategoriesLoaded(categories));
      }
    } catch (error) {
      emit(CategoriesError(error.toString()));
    }
  }

  Future<void> addCategory(String name) {
    return _mutate(
      () => repository.addCategory(name: name, communityId: communityId),
    );
  }

  Future<void> renameCategory(Object categoryId, String name) {
    return _mutate(
      () => repository.renameCategory(
        categoryId: categoryId,
        communityId: communityId,
        name: name,
      ),
    );
  }

  Future<void> setCategoryActive(Object categoryId, bool isActive) {
    return _mutate(
      () => repository.setCategoryActive(
        categoryId: categoryId,
        communityId: communityId,
        isActive: isActive,
      ),
    );
  }

  Future<void> _mutate(Future<void> Function() operation) async {
    emit(const CategoriesLoading());
    try {
      await operation();
      await fetchCategories();
    } catch (error) {
      emit(CategoriesError(error.toString()));
    }
  }
}

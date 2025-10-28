import 'package:flic_tv_assignment/domain/repositories/video_repository.dart';
import 'package:flic_tv_assignment/presentation/viewmodel/state/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  final VideoRepository repository;

  HomeCubit(this.repository) : super(HomeInitial());

  Future<void> loadCategories() async {
    emit(HomeLoading());
    try {
      final categories = await repository.getCategories();
      emit(HomeLoaded(categories));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  void retry() {
    loadCategories();
  }
}

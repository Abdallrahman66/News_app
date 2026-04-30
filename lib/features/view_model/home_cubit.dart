import 'package:bloc/bloc.dart';
import 'package:news_app/core/network/result_api.dart';
import 'package:news_app/features/Home/data/model/news_model.dart';
import 'package:news_app/features/Home/data/repo/repository/home_repository.dart';
import 'package:news_app/features/view_model/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this.repository}) : super(InitHomeState());
  final HomeRepository repository;
  final list = [];

  Future<void> getNews() async {
    emit(LoadingHomeState());

    final result = await repository.getNews();
    switch (result) {
      case SuccessApi<List<Articles>>():
        emit(SuccessHomeState(articles: result.data));
      case ErrorApi<List<Articles>>():
        emit(ErrorHomeState(errorMassage: result.errorMassage));
    }
  }
}

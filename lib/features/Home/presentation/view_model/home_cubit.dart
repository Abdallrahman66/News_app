import 'package:bloc/bloc.dart';
import 'package:news_app/core/network/result_api.dart';
import 'package:news_app/features/Home/domain/entity/news_model_entity.dart';

import 'package:news_app/features/Home/domain/use_case/get_news_use_case.dart';
import 'package:news_app/features/Home/presentation/view_model/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(newsUseCaseInjectable, {this.getNewsUseCase}) : super(InitHomeState());
  final GetNewsUseCase? getNewsUseCase;

  Future<void> getNews() async {
    emit(LoadingHomeState());

    final result = await getNewsUseCase!.invoke();
    switch (result) {
      case SuccessApi<List<ArticlesEntity>>():
        emit(SuccessHomeState(articles: result.data));
      case ErrorApi<List<ArticlesEntity>>():
        emit(ErrorHomeState(errorMassage: result.errorMassage));
    }
  }
}

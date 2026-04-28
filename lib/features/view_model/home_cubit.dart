import 'package:bloc/bloc.dart';
import 'package:news_app/core/network/result_api.dart';
import 'package:news_app/features/Home/data/api/home_api.dart';
import 'package:news_app/features/Home/data/model/news_model.dart';
import 'package:news_app/features/view_model/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(InitHomeState());
  List<Articles> articles = [];
  bool isLoading = false;
  String errorMassage = "";

  Future<void> getNews() async {
    emit(LoadingHomeState());

    final result = await HomeApi.getNews();
    switch (result) {
      case SuccessApi<NewsModel>():
        articles = result.data.articles ?? [];
        emit(SuccessHomeState());
        
      case ErrorApi<NewsModel>():
        errorMassage = result.errorMassage;
        
        emit(ErrorHomeState());

        break;
      default:
    }
  }
}



import 'package:news_app/features/Home/domain/entity/news_model_entity.dart';

abstract class HomeState {}

class InitHomeState extends HomeState {}

class LoadingHomeState extends HomeState {}

class SuccessHomeState extends HomeState {
  SuccessHomeState({required this.articles});
  List<ArticlesEntity> articles;
}

class ErrorHomeState extends HomeState {
  ErrorHomeState({required this.errorMassage});
  String errorMassage;
}

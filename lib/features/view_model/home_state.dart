// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:news_app/features/Home/data/model/news_model.dart';

abstract class HomeState {}

class InitHomeState extends HomeState{}

class LoadingHomeState extends HomeState {}

class SuccessHomeState extends HomeState {
  SuccessHomeState({required this.articles});
  List<Articles> articles;
}

class ErrorHomeState extends HomeState {
  ErrorHomeState({required this.errorMassage});
  String errorMassage;
}

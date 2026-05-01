import 'package:news_app/core/network/result_api.dart';
import 'package:news_app/features/Home/data/api/home_api.dart';
import 'package:news_app/features/Home/data/model/news_dto.dart';

import 'package:news_app/features/Home/domain/entity/news_model_entity.dart';

import 'package:news_app/features/Home/domain/repo/data_source/home_data_source_interface.dart';

class HomeRemoteDataSourceImp implements HomeDataSource {
  HomeRemoteDataSourceImp(this._api);
  final HomeApi _api;

  @override
  Future<ResultApi<NewsEntity>> getNews() async {
    final result = await _api.getNews();

    switch (result) {
      case SuccessApi<NewsDto>():
        final newsDto = result.data;
        return SuccessApi<NewsEntity>(newsDto.toEntity());
      case ErrorApi<NewsDto>():
        return ErrorApi<NewsEntity>(result.errorMassage);
    }
  }
}

HomeDataSource homeDataSourceInjectable() 
=> HomeRemoteDataSourceImp(HomeApi());

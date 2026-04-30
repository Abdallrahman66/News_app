import 'package:news_app/core/network/result_api.dart';
import 'package:news_app/features/Home/data/model/news_model.dart';

abstract interface class HomeDataSource {
  Future<ResultApi<NewsModel>> getNews(); 
}

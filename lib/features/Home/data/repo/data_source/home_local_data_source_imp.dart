import 'package:news_app/core/network/result_api.dart';
import 'package:news_app/features/Home/data/model/news_model.dart';
import 'package:news_app/features/Home/data/repo/data_source/home_data_source.dart';


class HomeLocalDataSourceImp implements HomeDataSource {
  @override
  Future<ResultApi<NewsModel>> getNews() {
    throw UnimplementedError();
  }

}

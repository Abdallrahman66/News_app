import 'package:news_app/core/network/result_api.dart';
import 'package:news_app/features/Home/domain/entity/news_model_entity.dart';
import 'package:news_app/features/Home/domain/repo/data_source/home_data_source_interface.dart';


class HomeLocalDataSourceImp implements HomeDataSource {
  @override
  Future<ResultApi<NewsEntity>> getNews() {
    throw UnimplementedError();
  }
}

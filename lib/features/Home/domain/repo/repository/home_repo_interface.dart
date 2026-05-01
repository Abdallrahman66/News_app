import 'package:news_app/core/network/result_api.dart';
import 'package:news_app/features/Home/domain/entity/news_model_entity.dart';

abstract interface class HomeRepository {

  Future<ResultApi<List<ArticlesEntity>>> getNews();

}

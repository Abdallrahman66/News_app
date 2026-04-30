import 'package:news_app/core/network/result_api.dart';
import 'package:news_app/features/Home/data/model/news_model.dart';
import 'package:news_app/features/Home/data/repo/data_source/home_data_source.dart';
import 'package:news_app/features/Home/data/repo/repository/home_repository.dart';

class HomeRepositoryImp implements HomeRepository {
  HomeRepositoryImp(this.dataSource);
  final HomeDataSource dataSource;

  @override
  Future<ResultApi<List<Articles>>> getNews() async {
    final result = await dataSource.getNews();
    switch (result) {
      case SuccessApi<NewsModel>():
        final list = result.data.articles ?? [];
        list.removeWhere((element) => element.urlToImage == null);
        return SuccessApi<List<Articles>>(list);

      case ErrorApi<NewsModel>():
        return ErrorApi<List<Articles>>(result.errorMassage);
    }
  }
}

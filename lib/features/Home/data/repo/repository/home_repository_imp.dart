import 'package:news_app/core/network/result_api.dart';
import 'package:news_app/features/Home/data/repo/data_source/home_remote_data_source_imp.dart';
import 'package:news_app/features/Home/domain/entity/news_model_entity.dart';
import 'package:news_app/features/Home/domain/repo/data_source/home_data_source_interface.dart';
import 'package:news_app/features/Home/domain/repo/repository/home_repo_interface.dart';


class HomeRepositoryImp implements HomeRepository {
  HomeRepositoryImp(this.dataSource);
  final HomeDataSource dataSource;

  @override
  Future<ResultApi<List<ArticlesEntity>>> getNews() async {
    final result = await dataSource.getNews();
    switch (result) {
      case SuccessApi<NewsEntity>():
        final list = result.data.articles ;
        list.removeWhere((element) => element.urlToImage.isEmpty);
        return SuccessApi<List<ArticlesEntity>>(list);

      case ErrorApi<NewsEntity>():
        return ErrorApi<List<ArticlesEntity>>(result.errorMassage);
    }
  }
}

HomeRepository homeRepositoryInjectable ()=>
HomeRepositoryImp(
  homeDataSourceInjectable()

);

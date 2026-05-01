import 'package:news_app/core/network/result_api.dart';
import 'package:news_app/features/Home/data/repo/repository/home_repository_imp.dart';
import 'package:news_app/features/Home/domain/entity/news_model_entity.dart';
import 'package:news_app/features/Home/domain/repo/repository/home_repo_interface.dart';

class GetNewsUseCase {
  GetNewsUseCase(this._repo);
  final HomeRepository _repo;
   Future<ResultApi<List<ArticlesEntity>>> invoke() => _repo.getNews();
}

GetNewsUseCase getNewsUseCaseInjectable() => GetNewsUseCase(
homeRepositoryInjectable()
);

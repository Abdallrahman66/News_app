import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:news_app/core/network/result_api.dart';
import 'package:news_app/features/Home/data/model/news_model.dart';
import 'package:news_app/features/Home/data/repo/data_source/home_data_source.dart';

class HomeRemoteDataSourceImp implements HomeDataSource {
  @override
  Future<ResultApi<NewsModel>> getNews() async {
    //https://newsapi.org/v2/everything?q=bitcoin&apiKey=484d353a4b014e99a4561e0f2b8f125a
    try {
      Uri url = Uri.https("newsapi.org", "/v2/everything", {
        "q": "bitcoin",
        "apiKey": "484d353a4b014e99a4561e0f2b8f125a",
      });

      var response = await http.get(url);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        String responseBody = response.body;
        Map<String, dynamic> json = jsonDecode(responseBody);
        final model = NewsModel.fromJson(json);
        return SuccessApi<NewsModel>(model);
      } else {
        return ErrorApi<NewsModel>("please try again");
      }
    } on SocketException {
      return ErrorApi<NewsModel>("No Internet connection");
    } catch (e) {
      return ErrorApi<NewsModel>("Error from Api ");
    }
  }
}

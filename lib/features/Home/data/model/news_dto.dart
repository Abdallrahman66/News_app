import 'package:news_app/features/Home/domain/entity/news_model_entity.dart';

class NewsDto {
  String? status;
  int? totalResults;
  List<ArticlesDto>? articles;

  NewsDto({this.status, this.totalResults, this.articles});

  NewsDto.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalResults = json['totalResults'];
    if (json['articles'] != null) {
      articles = <ArticlesDto>[];
      json['articles'].forEach((v) {
        articles!.add(ArticlesDto.fromJson(v));
      });
    }
  }
  NewsEntity toEntity() => NewsEntity(
    articles:articles?.map((e)=>e.toEntity()).toList() ?? [],
    status: status??"",
    totalResults: totalResults?? 0 ,

   
  );

 
}

class ArticlesDto {
  String? sourceName;
  String? sourceId;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? publishedAt;
  String? content;

  ArticlesDto({
    this.sourceName,
    this.sourceId,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  ArticlesDto.fromJson(Map<String, dynamic> json) {
    sourceName = json["source"]["name"];
    sourceId = json["source"]["id"];
    author = json['author'];
    title = json['title'];
    description = json['description'];
    url = json['url'];
    urlToImage = json['urlToImage'];
    publishedAt = json['publishedAt'];
    content = json['content'];
  }
  

  
  ArticlesEntity toEntity() => ArticlesEntity(
    sourceName: sourceName ?? "",
    author: author ?? "",
    content: content ?? "",
    description: description ?? "",
    publishedAt: publishedAt ?? "",
    sourceId: sourceId ?? "",
    title: title ?? "",
    url: url ?? "",
    urlToImage: urlToImage ?? "",
  );
}

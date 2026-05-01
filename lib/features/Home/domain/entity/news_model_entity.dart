class NewsEntity {
  const NewsEntity({
    this.status = "status",
    this.totalResults = 0,
    this.articles = const [],
  });
  final String status;
  final int totalResults;
  final List<ArticlesEntity> articles;
}

class ArticlesEntity {
  ArticlesEntity({
    this.sourceName = "sourceName",
    this.sourceId = "sourceId",
    this.author = "author",
    this.title = "title",
    this.description = "url",
    this.url = "",
    this.urlToImage = "urlToImage",
    this.publishedAt = "publishedAt",
    this.content = "content",
  });
  final String sourceName;
  final String sourceId;
  final String author;
  final String title;
  final String description;
  final String url;
  final String urlToImage;
  final String publishedAt;
  final String content;
}

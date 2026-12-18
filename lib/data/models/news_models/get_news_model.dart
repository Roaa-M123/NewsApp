import '../../../core/utils/text_cleaner.dart';
import '../../../domain/entity/news_entity/news_entity.dart';

class NewsModel {
  final int totalResults;
  final List<NewsArticleModel> articles;

  const NewsModel({required this.totalResults, required this.articles});

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    final rawArticles = json['articles'] as List<dynamic>? ?? [];
    return NewsModel(
      totalResults: json['totalResults'] as int? ?? 0,
      articles: rawArticles
          .map((item) => NewsArticleModel.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

class NewsArticleModel {
  final String? title;
  final String? description;
  final String? content;
  final String? author;
  final String? sourceName;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;

  const NewsArticleModel({
    this.title,
    this.description,
    this.content,
    this.author,
    this.sourceName,
    this.url,
    this.urlToImage,
    this.publishedAt,
  });

  factory NewsArticleModel.fromJson(Map<String, dynamic> json) {
    final source = json['source'] as Map<String, dynamic>?;
    final image = json['urlToImage'] as String?;
    return NewsArticleModel(
      title: cleanText(json['title'] as String?),
      description: cleanText(json['description'] as String?),
      content: cleanContent(json['content'] as String?),
      author: cleanText(json['author'] as String?),
      sourceName: cleanText(source?['name'] as String?),
      url: json['url'] as String?,
      urlToImage: (image == null || image.isEmpty) ? null : image,
      publishedAt: json['publishedAt'] as String?,
    );
  }

  factory NewsArticleModel.fromEntity(NewsEntity entity) {
    return NewsArticleModel(
      title: entity.title,
      description: entity.description,
      content: entity.content,
      author: entity.author,
      sourceName: entity.sourceName,
      url: entity.url,
      urlToImage: entity.urlToImage,
      publishedAt: entity.publishedAt,
    );
  }

  /// Used to store favorites ; mirrors the structure read by [fromJson].
  Map<String, dynamic> toJson() {
    return {
      'source': {'name': sourceName},
      'author': author,
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt,
      'content': content,
    };
  }

  NewsEntity toEntity() {
    return NewsEntity(
      title: title,
      description: description,
      content: content,
      author: author,
      sourceName: sourceName,
      url: url,
      urlToImage: urlToImage,
      publishedAt: publishedAt,
    );
  }
}



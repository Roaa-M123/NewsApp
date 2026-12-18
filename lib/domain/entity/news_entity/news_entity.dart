class NewsEntity {
  final String? title;
  final String? description;
  final String? content;
  final String? author;
  final String? sourceName;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;


  const NewsEntity({
    this.title,
    this.description,
    this.content,
    this.author,
    this.sourceName,
    this.url,
    this.urlToImage,
    this.publishedAt,
  });

  @override
  bool operator ==(Object other) =>
      other is NewsEntity && other.url != null && other.url == url;

  @override
  int get hashCode => url.hashCode;
}

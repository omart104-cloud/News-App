import 'package:news_c17_st/models/news_response.dart';
import 'package:news_c17_st/models/sources_response.dart';

abstract class HomeRemoteDataSource {
  Future<SourcesResponse> getSources(String categoryId);

  Future<NewsResponse> getNewsData(String sourceId);

  Future<NewsResponse> searchNews(String query);
}

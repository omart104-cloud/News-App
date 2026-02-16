import 'package:injectable/injectable.dart';
import 'package:news_c17_st/core/api_manager.dart';
import 'package:news_c17_st/data/dataSource/home_remote_data_source.dart';
import 'package:news_c17_st/models/news_response.dart';
import 'package:news_c17_st/models/sources_response.dart';

@Injectable(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final ApiManager apiManager;

  HomeRemoteDataSourceImpl(this.apiManager);

  @override
  Future<SourcesResponse> getSources(String categoryId) async {
    return apiManager.getSources(categoryId);
  }

  @override
  Future<NewsResponse> getNewsData(String sourceId) async {
    return apiManager.getNewsData(sourceId);
  }

  @override
  Future<NewsResponse> searchNews(String query) async {
    return apiManager.searchNews(query);
  }
}

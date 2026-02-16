import 'package:injectable/injectable.dart';
import 'package:news_c17_st/data/dataSource/home_remote_data_source.dart';
import 'package:news_c17_st/models/news_response.dart';
import 'package:news_c17_st/models/sources_response.dart';
import 'package:news_c17_st/domain/repository/home_repo.dart';

@Injectable(as: HomeRepo)
class HomeRepoImpl implements HomeRepo {
  final HomeRemoteDataSource dataSource;

  HomeRepoImpl(this.dataSource);

  @override
  Future<NewsResponse> getNewsData(String sourceId) async {
    return dataSource.getNewsData(sourceId);
  }

  @override
  Future<SourcesResponse> getSources(String catId) async {
    return dataSource.getSources(catId);
  }

  @override
  Future<NewsResponse> searchNews(String query) async {
    return dataSource.searchNews(query);
  }
}

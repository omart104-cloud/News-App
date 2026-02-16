import 'package:injectable/injectable.dart';
import 'package:news_c17_st/models/news_response.dart';
import 'package:news_c17_st/domain/repository/home_repo.dart';

@injectable
class SearchNewsUseCase {
  final HomeRepo repo;

  SearchNewsUseCase(this.repo);

  Future<NewsResponse> call(String query) {
    return repo.searchNews(query);
  }
}

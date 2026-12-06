import 'package:injectable/injectable.dart';
import 'package:news_c17_st/models/news_response.dart';
import 'package:news_c17_st/domain/repository/home_repo.dart';

@injectable
class GetNewsDataUseCase {
  final HomeRepo repo;

  GetNewsDataUseCase(this.repo);

  Future<NewsResponse> call(String sourceId) {
    return repo.getNewsData(sourceId);
  }
}

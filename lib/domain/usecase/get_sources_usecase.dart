import 'package:injectable/injectable.dart';
import 'package:news_c17_st/models/sources_response.dart';
import 'package:news_c17_st/domain/repository/home_repo.dart';

@injectable
class GetSourcesUseCase {
  final HomeRepo repo;

  GetSourcesUseCase(this.repo);

  Future<SourcesResponse> call(String categoryId) {
    return repo.getSources(categoryId);
  }
}

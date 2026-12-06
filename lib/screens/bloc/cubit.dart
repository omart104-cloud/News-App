import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:news_c17_st/domain/usecase/get_news_data_usecase.dart';
import 'package:news_c17_st/domain/usecase/get_sources_usecase.dart';
import 'package:news_c17_st/domain/usecase/search_news_usecase.dart';
import 'package:news_c17_st/models/category_model.dart';
import 'package:news_c17_st/models/news_response.dart';
import 'package:news_c17_st/models/sources_response.dart';
import 'package:news_c17_st/screens/bloc/states.dart';

@lazySingleton
class HomeCubit extends Cubit<HomeStates> {
  final GetSourcesUseCase getSourcesUseCase;
  final GetNewsDataUseCase getNewsDataUseCase;
  final SearchNewsUseCase searchNewsUseCase;

  HomeCubit(
    this.getSourcesUseCase,
    this.getNewsDataUseCase,
    this.searchNewsUseCase,
  ) : super(HomeInitState());

  static HomeCubit get(context) => BlocProvider.of(context);

  int selectedIndex = 0;
  List<Sources> sources = [];
  List<Articles> articles = [];
  CategoryModel? selectedCategory;
  bool isSearching = false;

  onTabChanges(int index) {
    selectedIndex = index;
    emit(HomeOnTabChanged());
    getNewsData(sources[selectedIndex].id ?? "");
  }

  void onCategorySelected(CategoryModel category) {
    selectedCategory = category;
    emit(HomeCategorySelectedState());
  }

  void onBackToCategories() {
    selectedCategory = null;
    emit(HomeReturnToCategoriesState());
  }

  void enableSearch() {
    isSearching = true;
    emit(HomeSearchState());
  }

  void disableSearch() {
    isSearching = false;
    emit(HomeSearchState());
  }

  Future<void> getNewsData(String sourceId) async {
    emit(GetNewsLoadingState());
    try {
      NewsResponse newsResponse = await getNewsDataUseCase(sourceId);

      articles = newsResponse.articles ?? [];
      emit(GetNewsSuccessState());
    } catch (e) {
      emit(GetNewsErrorState());
    }
  }

  Future<void> getSources(String categoryId) async {
    emit(GetSourcesLoadingState());
    try {
      selectedIndex = 0;
      SourcesResponse sourcesResponse = await getSourcesUseCase(categoryId);
      sources = sourcesResponse.sources ?? [];

      emit(GetSourcesSuccessState());
      if (sources.isNotEmpty) {
        getNewsData(sources[selectedIndex].id ?? "");
      }
    } catch (e) {
      emit(GetSourcesErrorState(e.toString()));
    }
  }

  Future<void> searchNews(String query) async {
    emit(SearchLoadingState());
    try {
      NewsResponse newsResponse = await searchNewsUseCase(query);
      articles = newsResponse.articles ?? [];
      emit(SearchSuccessState());
    } catch (e) {
      emit(SearchErrorState());
    }
  }
}

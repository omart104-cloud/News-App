abstract class HomeStates {}

class HomeInitState extends HomeStates {}

class HomeOnTabChanged extends HomeStates {}

class GetSourcesLoadingState extends HomeStates {}

class GetSourcesSuccessState extends HomeStates {}

class GetSourcesErrorState extends HomeStates {
  String error;
  GetSourcesErrorState(this.error);
}

class GetNewsLoadingState extends HomeStates {}

class GetNewsSuccessState extends HomeStates {}

class GetNewsErrorState extends HomeStates {}

class SearchLoadingState extends HomeStates {}

class SearchSuccessState extends HomeStates {}

class SearchErrorState extends HomeStates {}

class HomeCategorySelectedState extends HomeStates {}

class HomeReturnToCategoriesState extends HomeStates {}

class HomeSearchState extends HomeStates {}

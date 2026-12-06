// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import 'core/api_manager.dart' as _i331;
import 'data/dataSource/home_remote_data_source.dart' as _i216;
import 'data/dataSource/home_remote_data_source_impl.dart' as _i663;
import 'data/repository/home_remote_repo.dart' as _i374;
import 'domain/repository/home_repo.dart' as _i989;
import 'domain/usecase/get_news_data_usecase.dart' as _i739;
import 'domain/usecase/get_sources_usecase.dart' as _i36;
import 'domain/usecase/search_news_usecase.dart' as _i965;
import 'screens/bloc/cubit.dart' as _i712;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i331.ApiManager>(() => _i331.ApiManager());
    gh.factory<_i216.HomeRemoteDataSource>(
      () => _i663.HomeRemoteDataSourceImpl(gh<_i331.ApiManager>()),
    );
    gh.factory<_i989.HomeRepo>(
      () => _i374.HomeRepoImpl(gh<_i216.HomeRemoteDataSource>()),
    );
    gh.factory<_i739.GetNewsDataUseCase>(
      () => _i739.GetNewsDataUseCase(gh<_i989.HomeRepo>()),
    );
    gh.factory<_i36.GetSourcesUseCase>(
      () => _i36.GetSourcesUseCase(gh<_i989.HomeRepo>()),
    );
    gh.factory<_i965.SearchNewsUseCase>(
      () => _i965.SearchNewsUseCase(gh<_i989.HomeRepo>()),
    );
    gh.lazySingleton<_i712.HomeCubit>(
      () => _i712.HomeCubit(
        gh<_i36.GetSourcesUseCase>(),
        gh<_i739.GetNewsDataUseCase>(),
        gh<_i965.SearchNewsUseCase>(),
      ),
    );
    return this;
  }
}

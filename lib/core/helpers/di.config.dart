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
import 'package:portfolio/core/helpers/global_context.dart' as _i275;
import 'package:portfolio/core/helpers/loading_helper.dart' as _i417;
import 'package:portfolio/core/helpers/shared_pref_service.dart' as _i994;
import 'package:portfolio/core/http/dio_helper/actions/delete.dart' as _i70;
import 'package:portfolio/core/http/dio_helper/actions/get.dart' as _i462;
import 'package:portfolio/core/http/dio_helper/actions/patch.dart' as _i920;
import 'package:portfolio/core/http/dio_helper/actions/post.dart' as _i42;
import 'package:portfolio/core/http/dio_helper/actions/put.dart' as _i893;
import 'package:portfolio/core/http/dio_helper/utils/dio_header.dart' as _i842;
import 'package:portfolio/core/http/dio_helper/utils/dio_options.dart' as _i458;
import 'package:portfolio/core/http/dio_helper/utils/handle_errors.dart'
    as _i851;
import 'package:portfolio/core/http/dio_helper/utils/handle_json_response.dart'
    as _i488;
import 'package:portfolio/core/http/dio_helper/utils/handle_request_body.dart'
    as _i106;
import 'package:portfolio/core/http/generic_http/generic_http.dart' as _i841;
import 'package:portfolio/core/network/network_info.dart' as _i521;
import 'package:portfolio/features/app_update/data/data_sources/app_update_remote_data_source.dart'
    as _i365;
import 'package:portfolio/features/app_update/data/data_sources/impl_app_update_remote_data_source.dart'
    as _i486;
import 'package:portfolio/features/app_update/data/repositories/impl_app_update_repository.dart'
    as _i63;
import 'package:portfolio/features/app_update/domain/repositories/app_update_repository.dart'
    as _i783;
import 'package:portfolio/features/portfolio/data/data_sources/impl_portfolio_local_data_source.dart'
    as _i379;
import 'package:portfolio/features/portfolio/data/data_sources/impl_portfolio_remote_data_source.dart'
    as _i372;
import 'package:portfolio/features/portfolio/data/data_sources/portfolio_local_data_source.dart'
    as _i543;
import 'package:portfolio/features/portfolio/data/data_sources/portfolio_remote_data_source.dart'
    as _i925;
import 'package:portfolio/features/portfolio/data/repositories/impl_portfolio_repository.dart'
    as _i558;
import 'package:portfolio/features/portfolio/domain/repositories/portfolio_repository.dart'
    as _i1029;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.singleton<_i417.LoadingHelper>(() => _i417.LoadingHelper());
    gh.lazySingleton<_i275.GlobalContext>(() => _i275.GlobalContext());
    gh.lazySingleton<_i994.SharedPrefService>(() => _i994.SharedPrefService());
    gh.lazySingleton<_i70.Delete>(() => _i70.Delete());
    gh.lazySingleton<_i462.Get>(() => _i462.Get());
    gh.lazySingleton<_i920.Patch>(() => _i920.Patch());
    gh.lazySingleton<_i42.Post>(() => _i42.Post());
    gh.lazySingleton<_i893.Put>(() => _i893.Put());
    gh.lazySingleton<_i842.DioHeader>(() => _i842.DioHeader());
    gh.lazySingleton<_i458.DioOptions>(() => _i458.DioOptions());
    gh.lazySingleton<_i851.HandleErrors>(() => _i851.HandleErrors());
    gh.lazySingleton<_i488.HandleJsonResponse<dynamic>>(
      () => _i488.HandleJsonResponse<dynamic>(),
    );
    gh.lazySingleton<_i106.HandleRequestBody>(() => _i106.HandleRequestBody());
    gh.lazySingleton<_i841.GenericHttpImpl<dynamic>>(
      () => _i841.GenericHttpImpl<dynamic>(),
    );
    gh.lazySingleton<_i521.NetworkInfoImpl>(() => _i521.NetworkInfoImpl());
    gh.factory<_i1029.PortfolioRepository>(
      () => _i558.ImplPortfolioRepository(),
    );
    gh.factory<_i925.PortfolioRemoteDataSource>(
      () => _i372.ImplPortfolioRemoteDataSource(),
    );
    gh.factory<_i365.AppUpdateRemoteDataSource>(
      () => _i486.ImplAppUpdateRemoteDataSource(),
    );
    gh.factory<_i543.PortfolioLocalDataSource>(
      () => _i379.ImplPortfolioLocalDataSource(gh<_i994.SharedPrefService>()),
    );
    gh.factory<_i783.AppUpdateRepository>(
      () => _i63.ImplAppUpdateRepository(
        gh<_i365.AppUpdateRemoteDataSource>(),
        gh<_i994.SharedPrefService>(),
      ),
    );
    return this;
  }
}

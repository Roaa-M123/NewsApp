import 'package:get_it/get_it.dart';
import 'package:news_app_p/core/network/api_client.dart';

import '../../data/data_source/remote_data_source/ai_data_source.dart';
import '../../data/data_source/remote_data_source/fav_remote_datasource.dart';
import '../../data/data_source/remote_data_source/news_data_source.dart';
import '../../data/repository/ai_repository/ai_repository.dart';
import '../../data/repository/auth_repository/auth_repository.dart';
import '../../data/repository/favorites_repository/favorites_repository.dart';
import '../../data/repository/news_repository/news_repository.dart';
import '../../data/repository/settings_repository/settings_repository.dart';
import '../../domain/entity/news_entity/news_category.dart';
import '../../domain/base_repository/ai_base_repository/ai_base_repository.dart';
import '../../domain/base_repository/auth_base_repository/auth_base_repository.dart';
import '../../domain/base_repository/favorites_base_repository/favourities_base_repository.dart';
import '../../domain/base_repository/news_base_repository/news_base_repository.dart';
import '../../domain/base_repository/settings_base_repository/settings_base_repository.dart';
import '../../domain/use_case/ai_use_case/summarize_article_use_case.dart';
import '../../domain/use_case/news_use_cases/get_top_headlines_use_case.dart';
import '../../domain/use_case/news_use_cases/search_news_use_case.dart';
import '../../presentation/controllers/auth_cubit/auth_cubit.dart';
import '../../presentation/controllers/favorites_cubit/favorites_cubit.dart';
import '../../presentation/controllers/locale_cubit/locale_cubit.dart';
import '../../presentation/controllers/news_cubit/news_cubit.dart';
import '../../presentation/controllers/search_cubit/search_cubit.dart';
import '../../presentation/controllers/summary_cubit/summary_cubit.dart';
import '../../presentation/controllers/theme_cubit/theme_cubit.dart';
import '../network/ai_config.dart';
import '../network/dio_helper.dart';
import '../network/end_points.dart';
import '../network/news_api_key.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  // Network + data sources

  getIt.registerLazySingleton<ApiClient>(
    () => DioHelper(
      baseUrl: EndPoints.baseUrl,
      headers: {'X-Api-Key': ApiKey.newsApiKey},
    ),
    instanceName: 'news',
  );
  getIt.registerLazySingleton<ApiClient>(
    () => DioHelper(
      baseUrl: AiConfig.baseUrl,
      headers: {
        'Authorization': 'Bearer ${AiConfig.aiApiKey}',
        'Content-Type': 'application/json',
      },
      receiveTimeout: const Duration(seconds: 60),
    ),
    instanceName: 'ai',
  );
  getIt.registerLazySingleton(
    () => NewsDataSource(apiClient: getIt<ApiClient>(instanceName: 'news')),
  );

  getIt.registerLazySingleton(
    () => AiDataSource(apiClient: getIt<ApiClient>(instanceName: 'ai')),
  );
  getIt.registerLazySingleton(() => FavoritesRemoteDataSource());

  // Repositories
  getIt.registerLazySingleton<NewsBaseRepository>(
    () => NewsRepository(newsDataSource: getIt()),
  );
  getIt.registerLazySingleton<FavoritesBaseRepository>(
    () => FavoritesRepository(remoteDataSource: getIt()),
  );
  getIt.registerLazySingleton<AiBaseRepository>(
    () => AiRepository(aiDataSource: getIt()),
  );
  getIt.registerLazySingleton<AuthBaseRepository>(() => AuthRepository());
  getIt.registerLazySingleton<SettingsBaseRepository>(
    () => SettingsRepository(),
  );

  // Use cases
  getIt.registerLazySingleton(
    () => GetTopHeadlinesUseCase(newsBaseRepository: getIt()),
  );
  getIt.registerLazySingleton(
    () => SearchNewsUseCase(newsBaseRepository: getIt()),
  );
  getIt.registerLazySingleton(
    () => SummarizeArticleUseCase(aiBaseRepository: getIt()),
  );

  // Cubits
  getIt.registerFactory(() => AuthCubit(getIt(), getIt()));
  getIt.registerFactory(() => ThemeCubit(getIt(), getIt()));
  getIt.registerFactory(() => LocaleCubit(getIt(), getIt()));
  getIt.registerFactory(() => FavoritesCubit(getIt()));
  getIt.registerFactoryParam<NewsCubit, NewsCategory, void>(
    (category, _) => NewsCubit(getIt(), category),
  );
  getIt.registerFactory(() => SearchCubit(getIt()));
  getIt.registerFactory(() => SummaryCubit(getIt()));
}

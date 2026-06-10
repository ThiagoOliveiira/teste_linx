import 'package:get_it/get_it.dart';

import '../../features/features.dart';
import '../core.dart';

final sl = GetIt.instance; // sl = Service Locator

Future<void> initDependencyInjection() async {
  // 1. Externos / Core
  final appDatabase = await AppDatabase.getInstance();
  sl.registerSingleton<AppDatabase>(appDatabase);
  sl.registerLazySingleton<ApiClient>(() => ApiClient());

  // 2. Data Sources
  sl.registerLazySingleton<CustomerLocalDataSource>(() => CustomerLocalDataSourceImpl(sl()));
  sl.registerLazySingleton<ViaCepRemoteDataSource>(() => ViaCepRemoteDataSourceImpl(sl()));

  // 3. Repositories
  sl.registerLazySingleton<CustomerRepository>(() => CustomerRepositoryImpl(remoteDataSource: sl(), localDataSource: sl()));

  // 4. Use Cases
  sl.registerLazySingleton(() => GetAddressByCepUseCase(sl()));
  sl.registerLazySingleton(() => SaveCustomerUseCase(sl()));
  sl.registerLazySingleton(() => GetCustomersUseCase(sl()));
  sl.registerLazySingleton(() => DeleteCustomerUseCase(sl()));

  // // // 5. Cubits (Usamos factory para gerar uma nova instância sempre que entrarmos na tela)
  // sl.registerFactory(() => CustomerListCubit(getCustomersUseCase: sl(), deleteCustomerUseCase: sl()));
  // sl.registerFactory(() => CustomerFormCubit(getAddressByCepUseCase: sl(), saveCustomerUseCase: sl()));
}

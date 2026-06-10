import '../../../../core/core.dart';
import '../../../features.dart';

abstract class ViaCepRemoteDataSource {
  Future<AddressModel> getAddressByCep(String cep);
}

class ViaCepRemoteDataSourceImpl implements ViaCepRemoteDataSource {
  final ApiClient apiClient;

  ViaCepRemoteDataSourceImpl(this.apiClient);

  @override
  Future<AddressModel> getAddressByCep(String cep) async {
    try {
      // O seu ApiClient já resolve a URL Base e aplica os timeouts
      final response = await apiClient.get<Map<String, dynamic>>('/ws/$cep/json/');

      if (response == null) {
        throw const AppError(AppErrorType.parsing);
      }

      return AddressModel.fromJson(response);
    } catch (e) {
      // Se já for um AppError (lançado pelo interceptor ou pelo de erro do JSON), repassa.
      // Caso contrário, garante o mapeamento.
      throw mapToAppError(e);
    }
  }
}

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
      final response = await apiClient.get<Map<String, dynamic>>('/ws/$cep/json/');

      if (response == null) {
        throw const AppError(AppErrorType.parsing);
      }

      return AddressModel.fromJson(response);
    } catch (e) {
      throw mapToAppError(e);
    }
  }
}

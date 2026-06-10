import '../../../core/core.dart';
import '../../features.dart';

class GetAddressByCepUseCase {
  final CustomerRepository repository;

  GetAddressByCepUseCase(this.repository);

  Future<AddressEntity> call(String cep) async {
    final cleanCep = cep.replaceAll(RegExp(r'[^0-9]'), '').trim();

    // Se o usuário digitar um CEP incompleto, já barramos aqui com seu AppError
    if (cleanCep.length != 8) {
      throw const AppError(AppErrorType.unknown, message: 'O CEP deve conter exatamente 8 números.');
    }

    return await repository.getAddressByCep(cep);
  }
}

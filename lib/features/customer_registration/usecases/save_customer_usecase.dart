import '../../../core/core.dart';
import '../../features.dart';

class SaveCustomerUseCase {
  final CustomerRepository repository;

  SaveCustomerUseCase(this.repository);

  Future<void> call(CustomerEntity customer) async {
    // Usando seu AppError para manter o padrão de mensagens do app
    if (customer.name.trim().isEmpty) {
      throw const AppError(AppErrorType.unknown, message: 'O nome do cliente é obrigatório.');
    }

    if (customer.address.cep.isEmpty || customer.address.city.isEmpty) {
      throw const AppError(AppErrorType.unknown, message: 'O cliente deve possuir um endereço válido.');
    }

    return await repository.saveCustomer(customer);
  }
}

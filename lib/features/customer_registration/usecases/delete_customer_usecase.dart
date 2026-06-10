import '../../../core/core.dart';
import '../../features.dart';

class DeleteCustomerUseCase {
  final CustomerRepository repository;

  DeleteCustomerUseCase(this.repository);

  Future<void> call(String id) async {
    // Usando seu AppError para manter a consistência arquitetural
    if (id.trim().isEmpty) {
      throw const AppError(AppErrorType.unknown, message: 'ID inválido para exclusão.');
    }
    return await repository.deleteCustomer(id);
  }
}

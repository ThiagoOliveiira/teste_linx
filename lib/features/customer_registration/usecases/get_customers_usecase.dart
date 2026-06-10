import '../../features.dart';

class GetCustomersUseCase {
  final CustomerRepository repository;

  GetCustomersUseCase(this.repository);

  Future<List<CustomerEntity>> call() async {
    return await repository.getCustomers();
  }
}

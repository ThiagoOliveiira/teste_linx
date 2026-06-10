import '../../features.dart';

abstract class CustomerRepository {
  Future<AddressEntity> getAddressByCep(String cep);
  Future<List<CustomerEntity>> getCustomers();
  Future<void> saveCustomer(CustomerEntity customer);
  Future<void> deleteCustomer(String id);
}

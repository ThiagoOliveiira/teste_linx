import '../../../features.dart';

class CustomerRepositoryImpl implements CustomerRepository {
  final ViaCepRemoteDataSource remoteDataSource;
  final CustomerLocalDataSource localDataSource;

  CustomerRepositoryImpl({required this.remoteDataSource, required this.localDataSource});

  @override
  Future<AddressEntity> getAddressByCep(String cep) async {
    return await remoteDataSource.getAddressByCep(cep);
  }

  @override
  Future<List<CustomerEntity>> getCustomers() async {
    return await localDataSource.getCustomers();
  }

  @override
  Future<void> saveCustomer(CustomerEntity customer) async {
    final model = CustomerModel.fromEntity(customer);
    return await localDataSource.saveCustomer(model);
  }

  @override
  Future<void> deleteCustomer(String id) async {
    return await localDataSource.deleteCustomer(id);
  }
}

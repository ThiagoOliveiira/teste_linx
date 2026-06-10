import '../../../../core/core.dart';
import '../../../features.dart';

abstract class CustomerLocalDataSource {
  Future<List<CustomerModel>> getCustomers();
  Future<void> saveCustomer(CustomerModel customer);
  Future<void> deleteCustomer(String id);
}

class CustomerLocalDataSourceImpl implements CustomerLocalDataSource {
  final AppDatabase appDatabase;

  CustomerLocalDataSourceImpl(this.appDatabase);

  @override
  Future<List<CustomerModel>> getCustomers() async {
    try {
      final db = appDatabase.database;
      final List<Map<String, dynamic>> maps = await db.query('customers');
      return maps.map((map) => CustomerModel.fromMap(map)).toList();
    } catch (e) {
      throw mapToAppError(e);
    }
  }

  @override
  Future<void> saveCustomer(CustomerModel customer) async {
    try {
      final db = appDatabase.database;
      if (customer.id != null) {
        await db.update('customers', customer.toMap(), where: 'id = ?', whereArgs: [int.parse(customer.id!)]);
      } else {
        await db.insert('customers', customer.toMap());
      }
    } catch (e) {
      throw mapToAppError(e);
    }
  }

  @override
  Future<void> deleteCustomer(String id) async {
    try {
      final db = appDatabase.database;
      await db.delete('customers', where: 'id = ?', whereArgs: [int.parse(id)]);
    } catch (e) {
      throw mapToAppError(e);
    }
  }
}

import '../../../features.dart';

class CustomerModel extends CustomerEntity {
  const CustomerModel({super.id, required super.name, required super.address});

  Map<String, dynamic> toMap() {
    return {if (id != null) 'id': int.tryParse(id!), 'name': name, 'cep': address.cep, 'street': address.street, 'neighborhood': address.neighborhood, 'city': address.city, 'state': address.state};
  }

  factory CustomerModel.fromMap(Map<String, dynamic> map) {
    return CustomerModel(
      id: map['id']?.toString(),
      name: map['name'] as String,
      address: AddressEntity(cep: map['cep'] as String, street: map['street'] as String, neighborhood: map['neighborhood'] as String, city: map['city'] as String, state: map['state'] as String),
    );
  }

  // Permite converter uma Entidade pura vinda do Domain em um Model de dados
  factory CustomerModel.fromEntity(CustomerEntity entity) {
    return CustomerModel(id: entity.id, name: entity.name, address: entity.address);
  }
}

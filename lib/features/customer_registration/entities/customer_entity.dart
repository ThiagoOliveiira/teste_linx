import 'package:equatable/equatable.dart';

import '../../features.dart';

class CustomerEntity extends Equatable {
  final String? id;
  final String name;
  final AddressEntity address;

  const CustomerEntity({this.id, required this.name, required this.address});

  CustomerEntity copyWith({String? id, String? name, AddressEntity? address}) {
    return CustomerEntity(id: id ?? this.id, name: name ?? this.name, address: address ?? this.address);
  }

  @override
  List<Object?> get props => [id, name, address];
}

import '../../../../core/core.dart';
import '../../../features.dart';

class AddressModel extends AddressEntity {
  const AddressModel({required super.cep, required super.street, required super.neighborhood, required super.city, required super.state});

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    if (json['erro'] == true || json['erro'] == 'true') {
      throw const AppError(AppErrorType.notFound, message: 'CEP inexistente na base do ViaCEP.');
    }

    return AddressModel(cep: json['cep'] ?? '', street: json['logradouro'] ?? '', neighborhood: json['bairro'] ?? '', city: json['localidade'] ?? '', state: json['uf'] ?? '');
  }
}

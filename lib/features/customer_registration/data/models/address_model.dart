import '../../../../core/core.dart';
import '../../../features.dart';

class AddressModel extends AddressEntity {
  const AddressModel({required super.cep, required super.street, required super.neighborhood, required super.city, required super.state});

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    // Tratamento específico da API do ViaCEP que retorna 200 OK mas com a flag erro
    if (json['erro'] == true || json['erro'] == 'true') {
      throw const AppError(AppErrorType.notFound, message: 'CEP inexistente na base do ViaCEP.');
    }

    return AddressModel(cep: json['cep'] ?? '', street: json['logradouro'] ?? '', neighborhood: json['bairro'] ?? '', city: json['localidade'] ?? '', state: json['uf'] ?? '');
  }
}

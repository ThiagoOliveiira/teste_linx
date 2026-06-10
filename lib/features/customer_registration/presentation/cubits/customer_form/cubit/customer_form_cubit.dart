import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/core.dart';
import '../../../../../features.dart';

part 'customer_form_state.dart';

class CustomerFormCubit extends Cubit<CustomerFormState> {
  final GetAddressByCepUseCase getAddressByCepUseCase;
  final SaveCustomerUseCase saveCustomerUseCase;

  CustomerFormCubit({required this.getAddressByCepUseCase, required this.saveCustomerUseCase}) : super(CustomerFormInitial());

  Future<void> searchCep(String cep) async {
    if (cep.replaceAll(RegExp(r'[^0-9]'), '').length != 8) return;

    emit(CustomerFormCepLoading());
    try {
      final address = await getAddressByCepUseCase(cep);
      emit(CustomerFormCepSuccess(address));
    } catch (e) {
      if (e is AppError) {
        emit(CustomerFormCepError(e.userMessage));
      } else {
        emit(const CustomerFormCepError('Erro ao buscar o CEP solicitado.'));
      }
    }
  }

  Future<void> saveCustomer(CustomerEntity customer) async {
    emit(CustomerFormSaveLoading());
    try {
      await saveCustomerUseCase(customer);
      emit(CustomerFormSaveSuccess());
    } catch (e) {
      if (e is AppError) {
        emit(CustomerFormError(e.userMessage));
      } else {
        emit(const CustomerFormError('Erro ao tentar salvar os dados do cliente.'));
      }
    }
  }
}

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/core.dart';
import '../../../../../features.dart';

part 'customer_list_state.dart';

class CustomerListCubit extends Cubit<CustomerListState> {
  final GetCustomersUseCase getCustomersUseCase;
  final DeleteCustomerUseCase deleteCustomerUseCase;

  CustomerListCubit({required this.getCustomersUseCase, required this.deleteCustomerUseCase}) : super(CustomerListInitial());

  Future<void> loadCustomers() async {
    emit(CustomerListLoading());
    try {
      final customers = await getCustomersUseCase();
      emit(CustomerListSuccess(customers));
    } catch (e) {
      if (e is AppError) {
        emit(CustomerListError(e.userMessage));
      } else {
        emit(const CustomerListError('Falha ao carregar a lista de clientes.'));
      }
    }
  }

  Future<void> deleteCustomer(String id) async {
    try {
      await deleteCustomerUseCase(id);
      await loadCustomers(); // Atualiza a lista após deletar
    } catch (e) {
      if (e is AppError) {
        emit(CustomerListError(e.userMessage));
      } else {
        emit(const CustomerListError('Não foi possível excluir o cliente.'));
      }
    }
  }
}

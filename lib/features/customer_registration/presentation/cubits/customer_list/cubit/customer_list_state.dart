part of 'customer_list_cubit.dart';

sealed class CustomerListState extends Equatable {
  const CustomerListState();
  @override
  List<Object?> get props => [];
}

class CustomerListInitial extends CustomerListState {}

class CustomerListLoading extends CustomerListState {}

class CustomerListSuccess extends CustomerListState {
  final List<CustomerEntity> customers;
  const CustomerListSuccess(this.customers);
  @override
  List<Object?> get props => [customers];
}

class CustomerListError extends CustomerListState {
  final String message;
  const CustomerListError(this.message);
  @override
  List<Object?> get props => [message];
}

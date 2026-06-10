part of 'customer_form_cubit.dart';

sealed class CustomerFormState extends Equatable {
  const CustomerFormState();
  @override
  List<Object?> get props => [];
}

class CustomerFormInitial extends CustomerFormState {}

class CustomerFormCepLoading extends CustomerFormState {}

class CustomerFormCepSuccess extends CustomerFormState {
  final AddressEntity address;
  const CustomerFormCepSuccess(this.address);
  @override
  List<Object?> get props => [address];
}

class CustomerFormSaveLoading extends CustomerFormState {}

class CustomerFormSaveSuccess extends CustomerFormState {}

class CustomerFormError extends CustomerFormState {
  final String message;
  const CustomerFormError(this.message);
  @override
  List<Object?> get props => [message];
}

class CustomerFormCepError extends CustomerFormState {
  final String message;
  const CustomerFormCepError(this.message);

  @override
  List<Object?> get props => [message];
}

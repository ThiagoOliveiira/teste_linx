import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/core.dart';
import '../../../features.dart';

class CustomerFormPage extends StatefulWidget {
  final CustomerEntity? customerToEdit;

  const CustomerFormPage({super.key, this.customerToEdit});

  static const routeName = 'CustomerFormPage';

  @override
  State<CustomerFormPage> createState() => _CustomerFormPageState();
}

class _CustomerFormPageState extends State<CustomerFormPage> {
  final _formKey = GlobalKey<FormState>();
  late CustomerFormCubit _cubit;

  final _nameController = TextEditingController();
  final _cepController = TextEditingController();
  final _streetController = TextEditingController();
  final _neighborhoodController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();

  String _lastValidCep = '';

  bool get isEditing => widget.customerToEdit != null;

  @override
  void initState() {
    super.initState();

    if (isEditing) {
      final c = widget.customerToEdit!;
      _nameController.text = c.name;
      _cepController.text = c.address.cep;
      _streetController.text = c.address.street;
      _neighborhoodController.text = c.address.neighborhood;
      _cityController.text = c.address.city;
      _stateController.text = c.address.state;

      _lastValidCep = c.address.cep.replaceAll(RegExp(r'[^0-9]'), '');
    }

    _cepController.addListener(_onCepChanged);
  }

  void _onCepChanged() {
    final cleanCep = _cepController.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleanCep.length == 8) {
      if (cleanCep != _lastValidCep) {
        _lastValidCep = cleanCep;
        _cubit.searchCep(cleanCep);
      }
    } else if (cleanCep.length < 8 && (_streetController.text.isNotEmpty || _lastValidCep.isNotEmpty)) {
      _lastValidCep = '';
      _clearAddressFields();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _cubit = context.read<CustomerFormCubit>();
  }

  @override
  void dispose() {
    _cepController.removeListener(_onCepChanged);
    _nameController.dispose();
    _cepController.dispose();
    _streetController.dispose();
    _neighborhoodController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final customer = CustomerEntity(
        id: widget.customerToEdit?.id,
        name: _nameController.text,
        address: AddressEntity(cep: _cepController.text, street: _streetController.text, neighborhood: _neighborhoodController.text, city: _cityController.text, state: _stateController.text),
      );
      _cubit.saveCustomer(customer);
    }
  }

  void _clearAddressFields() {
    _streetController.clear();
    _neighborhoodController.clear();
    _cityController.clear();
    _stateController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CustomerFormCubit, CustomerFormState>(
      listenWhen: (previous, current) => previous != current,
      listener: (context, state) {
        if (state is CustomerFormError) {
          showGenericDialog(
            context: context,
            title: 'Ops!',
            icon: Icons.location_off_outlined,
            content: Text(state.message, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)),
            onConfirm: () {
              context.pop();
            },
          );
        }

        if (state is CustomerFormCepSuccess) {
          _streetController.text = state.address.street;
          _neighborhoodController.text = state.address.neighborhood;
          _cityController.text = state.address.city;
          _stateController.text = state.address.state;
        }

        if (state is CustomerFormCepError) {
          showGenericDialog(
            context: context,
            title: 'CEP Não Encontrado',
            icon: Icons.location_off_outlined,
            content: Text(state.message, textAlign: TextAlign.center, style: const TextStyle(fontSize: 16)),
            onConfirm: () {
              _clearAddressFields();
              _lastValidCep = '';
              context.pop();
            },
          );
        }
        if (state is CustomerFormSaveSuccess) {
          context.pop(true);
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: Text(isEditing ? 'Editar Cliente' : 'Novo Cliente')),
          body: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                Column(
                  spacing: 12,
                  children: [
                    CustomTextFormField(controller: _nameController, enable: true, labelText: 'Nome do Cliente*', validator: (v) => v == null || v.trim().isEmpty ? 'Nome obrigatório' : null),
                    CustomTextFormField(
                      controller: _cepController,
                      labelText: 'CEP*',
                      enable: true,
                      suffixIcon: state is CustomerFormCepLoading ? const SizedBox(width: 20, height: 20, child: Padding(padding: EdgeInsets.all(12), child: CircularProgressIndicator(strokeWidth: 2))) : null,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly, CepInputFormatter()],
                      validator: (v) => v == null || v.replaceAll(RegExp(r'[^0-9]'), '').length != 8 ? 'CEP inválido' : null,
                    ),
                    CustomTextFormField(controller: _streetController, labelText: 'Rua', readOnly: true),
                    CustomTextFormField(controller: _neighborhoodController, labelText: 'Bairro', readOnly: true),
                    CustomTextFormField(controller: _cityController, labelText: 'Cidade', readOnly: true),
                    CustomTextFormField(controller: _stateController, labelText: 'UF', readOnly: true),
                  ],
                ),
              ],
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ElevatedButton(
                style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.green[400])),
                onPressed: state is CustomerFormSaveLoading ? null : _submitForm,
                child: state is CustomerFormSaveLoading ? const CircularProgressIndicator() : const Text('Salvar Cliente', style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
        );
      },
    );
  }
}

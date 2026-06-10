import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubits/cubits.dart';
import '../widgets/widgets.dart';
import 'pages.dart';

class CustomerListPage extends StatefulWidget {
  const CustomerListPage({super.key});

  @override
  State<CustomerListPage> createState() => _CustomerListPageState();

  static const routeName = 'CustomerListPage';
}

class _CustomerListPageState extends State<CustomerListPage> {
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CustomerListCubit>();
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro de Clientes')),
      body: BlocConsumer<CustomerListCubit, CustomerListState>(
        listener: (context, state) {
          if (state is CustomerListError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.red));
          }
        },
        builder: (context, state) {
          if (state is CustomerListLoading) const Center(child: CircularProgressIndicator());

          if (state is CustomerListSuccess) {
            if (state.customers.isEmpty) {
              return const Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [Icon(Icons.info_outline, size: 40), Text('Nenhum cliente cadastrado ainda.', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500))],
                ),
              );
            }
            return ListView.builder(
              itemCount: state.customers.length,
              itemBuilder: (context, index) {
                final customer = state.customers[index];
                return CustomerCardWidget(
                  customer: customer,
                  onEdit: () async {
                    final result = await context.pushNamed(CustomerFormPage.routeName, extra: customer);

                    if (result == true) cubit.loadCustomers();
                  },
                  onDelete: () => cubit.deleteCustomer(customer.id!),
                );
              },
            );
          }
          return const Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,

              children: [Icon(Icons.info_outline, size: 40), Text('Erro ao carregar registros.')],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green[400],
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          final result = await context.pushNamed(CustomerFormPage.routeName);

          if (result == true) cubit.loadCustomers();
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../../features.dart';

Widget makeCustomerListPage() => BlocProvider(create: (context) => makeCustomerListCubit()..loadCustomers(), child: CustomerListPage());

CustomerListCubit makeCustomerListCubit() => CustomerListCubit(deleteCustomerUseCase: GetIt.I<DeleteCustomerUseCase>(), getCustomersUseCase: GetIt.I<GetCustomersUseCase>());

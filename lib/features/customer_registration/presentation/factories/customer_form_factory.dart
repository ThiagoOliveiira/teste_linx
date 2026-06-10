import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../../features.dart';

Widget makeCustomerFormPage({CustomerEntity? customer}) => BlocProvider(create: (_) => makeCustomerFormCubit(), child: CustomerFormPage(customerToEdit: customer));

CustomerFormCubit makeCustomerFormCubit() => CustomerFormCubit(getAddressByCepUseCase: GetIt.I<GetAddressByCepUseCase>(), saveCustomerUseCase: GetIt.I<SaveCustomerUseCase>());

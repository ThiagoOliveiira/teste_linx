import 'package:go_router/go_router.dart';

import '../../features/features.dart';

class AppRouter {
  AppRouter._();

  static GoRouter get routes {
    return GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(path: '/', name: CustomerListPage.routeName, builder: (context, state) => makeCustomerListPage()),
        GoRoute(
          path: '/customerForm',
          name: CustomerFormPage.routeName,
          builder: (context, state) {
            final customer = state.extra as CustomerEntity?;
            return makeCustomerFormPage(customer: customer);
          },
        ),
      ],
    );
  }
}

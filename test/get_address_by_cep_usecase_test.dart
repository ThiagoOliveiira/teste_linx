import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:teste_linx/core/core.dart';
import 'package:teste_linx/features/features.dart';

class MockCustomerRepository extends Mock implements CustomerRepository {}

void main() {
  late GetAddressByCepUseCase useCase;
  late MockCustomerRepository mockCustomerRepository;

  const tCep = '65000000';

  const tAddress = AddressEntity(cep: '65000-000', street: 'Avenida Jerônimo de Albuquerque', neighborhood: 'Cohafuma', city: 'São Luís', state: 'MA');

  setUp(() {
    mockCustomerRepository = MockCustomerRepository();
    useCase = GetAddressByCepUseCase(mockCustomerRepository);
  });

  group('GetAddressByCepUseCase', () {
    test('Deve retornar um [AddressEntity] quando o repositório encontrar o CEP com sucesso', () async {
      when(() => mockCustomerRepository.getAddressByCep(any())).thenAnswer((_) async => tAddress);

      final result = await useCase(tCep);

      expect(result, equals(tAddress));

      verify(() => mockCustomerRepository.getAddressByCep(tCep)).called(1);
      verifyNoMoreInteractions(mockCustomerRepository);
    });

    test('Deve propagar uma [AppError] quando o repositório falhar ou não encontrar o CEP', () async {
      const expectedError = AppError(AppErrorType.notFound, message: 'CEP não localizado na base de dados.');
      when(() => mockCustomerRepository.getAddressByCep(any())).thenThrow(expectedError);

      expect(() => useCase(tCep), throwsA(equals(expectedError)));

      verify(() => mockCustomerRepository.getAddressByCep(tCep)).called(1);
      verifyNoMoreInteractions(mockCustomerRepository);
    });
  });
}

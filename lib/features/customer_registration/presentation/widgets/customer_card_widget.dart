import 'package:flutter/material.dart';

import '../../domain/entities/customer_entity.dart';

class CustomerCardWidget extends StatelessWidget {
  final CustomerEntity customer;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const CustomerCardWidget({super.key, required this.customer, required this.onEdit, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16), // Bordas arredondadas modernas
        border: Border.all(
          color: Colors.grey.shade200, // Linha sutil de contorno
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02), // Sombra extremamente leve
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ícone com as iniciais ou um avatar minimalista do cliente
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(color: theme.colorScheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Icon(Icons.person_outline, color: theme.colorScheme.primary, size: 22),
            ),
            const SizedBox(width: 16),

            // Informações do Cliente (Ocupa o espaço restante)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(customer.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: theme.colorScheme.onSurface)),
                  const SizedBox(height: 6),
                  Text('${customer.address.street}, ${customer.address.neighborhood}', style: TextStyle(fontSize: 14, color: theme.colorScheme.secondary)),
                  Text('${customer.address.city} - ${customer.address.state}', style: TextStyle(fontSize: 14, color: theme.colorScheme.secondary)),
                  const SizedBox(height: 8),

                  // Badge estilizado para o CEP
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(6)),
                    child: Text('CEP: ${customer.address.cep}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey.shade700)),
                  ),
                ],
              ),
            ),

            // Coluna Lateral de Ações (Edit / Delete)
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(icon: const Icon(Icons.edit_outlined, size: 20), color: theme.colorScheme.primary, visualDensity: VisualDensity.compact, onPressed: onEdit, tooltip: 'Editar'),
                IconButton(icon: const Icon(Icons.delete_outline, size: 20), color: theme.colorScheme.error, visualDensity: VisualDensity.compact, onPressed: onDelete, tooltip: 'Excluir'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

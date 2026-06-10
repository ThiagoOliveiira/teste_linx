import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../presentation.dart';

Future<T?> showGenericDialog<T>({
  required BuildContext context,
  required String title,
  required Widget content,
  String? buttonText,
  VoidCallback? onConfirm, // Ajustado de onCancel para onConfirm
  IconData? icon,
}) {
  return showDialog<T>(context: context, barrierDismissible: false, builder: (_) => DsGenericDialogComponent(title: title, content: content, buttonText: buttonText, onConfirm: onConfirm, icon: icon));
}

class DsGenericDialogComponent extends StatelessWidget {
  final String title;
  final Widget content;
  final String? buttonText;
  final VoidCallback? onConfirm;
  final IconData? icon;

  const DsGenericDialogComponent({super.key, required this.title, required this.content, this.buttonText, this.onConfirm, this.icon});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon ?? Icons.error_outline, size: 40, color: Colors.red),
            SizedBox(height: 20),
            Text(title, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            content,
            SizedBox(height: 50),
            DsButtonComponent(
              text: buttonText ?? 'Ok',
              onPressed: () {
                if (onConfirm != null) {
                  onConfirm!();
                } else {
                  context.pop();
                }
              },
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

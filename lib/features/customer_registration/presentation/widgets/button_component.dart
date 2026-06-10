import 'package:flutter/material.dart';

class DsButtonComponent extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;

  const DsButtonComponent({super.key, required this.text, this.onPressed, this.isLoading = false, this.icon});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, 40),
        backgroundColor: Colors.green[400],
        foregroundColor: theme.colorScheme.onPrimary,
        disabledBackgroundColor: theme.colorScheme.primary.withValues(alpha: 0.4),
        disabledForegroundColor: theme.colorScheme.onPrimary.withValues(alpha: 0.6),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.5, color: theme.colorScheme.onPrimary),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      ),
      onPressed: isLoading ? null : onPressed,
      child: AnimatedSwitcher(duration: const Duration(milliseconds: 200), child: Text(text)),
    );
  }
}

import 'package:material_ui/material_ui.dart';

class BotaoPadrao extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final double fontSize;
  final VoidCallback onClick;
  final Color? borderColor;

  const BotaoPadrao({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.fontSize,
    required this.onClick,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onClick,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
          side: borderColor != null
              ? BorderSide(color: borderColor!, width: 2)
              : BorderSide.none,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      child: Text(label, style: TextStyle(fontSize: fontSize)),
    );
  }
}

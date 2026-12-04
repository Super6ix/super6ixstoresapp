// TODO Implement this library.
import 'package:flutter/material.dart';

const kNavy = Color(0xFF1B1464);
const kOrange = Color(0xFFF58634);

class AppField extends StatefulWidget {
  final String hint;
  final bool isPassword;
  final TextInputType? KeyboardType;
  final TextEditingController? controller;

  const AppField({
    super.key,
    required this.hint,
    this.isPassword = false,
    this.KeyboardType,
    this.controller,
  });

  @override
  State<AppField> createState() => _AppFieldState();
}

class _AppFieldState extends State<AppField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: kNavy, width: 1.2),
    );
    return TextField(
      controller: widget.controller,
      keyboardType: widget.KeyboardType,
      obscureText: widget.isPassword && _hidden,
      decoration: InputDecoration(
        hintText: widget.hint,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: const BorderSide(color: kOrange, width: 1.8),
        ),
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  _hidden ? Icons.visibility_off : Icons.visibility,
                  color: kNavy,
                ),
                onPressed: () => setState(() => _hidden = !_hidden),
              )
            : null,
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: kOrange,
          foregroundColor: Colors.white,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class ImagePlaceholder extends StatelessWidget {
  final double? height;
  final double radius;
  final IconData icon;
  const ImagePlaceholder({
    super.key,
    this.height,
    this.radius = 12,
    this.icon = Icons.checkroom,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Center(child: Icon(icon, size: 40, color: Colors.grey.shade600)),
    );
  }
}

import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({super.key, required this.label, required this.controller, required this.isObscure,  this.isPassword = false,});
  final String label;
  final TextEditingController controller;
  final bool isObscure;
  final bool isPassword;
  

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscure = true; 
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label, 
          style: const TextStyle(color: Colors.black87, 
          fontSize: 16,
          fontWeight: FontWeight.w500),),
        const SizedBox(height: 4),
          TextFormField(
            controller: widget.controller,
            obscureText: widget.isPassword ? _obscure : false,
            
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none
              ),
              filled: true,
              fillColor: Colors.grey[100],
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              suffixIcon: widget.isPassword
              ? IconButton(
                  icon: Icon(
                    _obscure ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() => _obscure = !_obscure);
                  },
                )
              : null,
            ),
            
          ),
      ],
    );
  }
}
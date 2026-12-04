import 'dart:convert';
import 'package:flutter/material.dart';
import 'widgets.dart';
import 'package:http/http.dart' as http;
import 'splash_page.dart' hide kNavy;

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  String _gender = 'Men';

  @override
  void dispose() {
    for (final c in [_name, _email, _phone, _password, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (_password.text != _confirm.text) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
      return;
    }
    try {
      final url = Uri.parse('https://super6ix.com/api/register');

      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': _name.text.trim(),
          'email': _email.text.trim(),
          'phone': _phone.text.trim(),
          'password': _password.text.trim(),
        }),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Sign up successful!')));
      } else {
        final errorData = jsonDecode(response.body);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorData['message'] ?? 'Sign up failed')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('An error occured: $e')));
    }
  }

  Widget _genderSelector() {
    const options = ['Men', 'Women', 'Kids'];
    return Container(
      height: 44,
      decoration: BoxDecoration(
        border: Border.all(color: kNavy),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: options.map((o) {
          final selected = o == _gender;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _gender = o),
              child: Container(
                decoration: BoxDecoration(
                  color: selected ? kNavy : Colors.transparent,
                  borderRadius: BorderRadius.circular(22),
                ),
                alignment: Alignment.center,
                child: Text(
                  o,
                  style: TextStyle(
                    color: selected ? Colors.white : kNavy,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _social(IconData icon, Color color) => Container(
    width: 56,
    height: 56,
    margin: const EdgeInsets.symmetric(horizontal: 8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(.12), blurRadius: 8),
      ],
    ),
    child: Icon(icon, color: color, size: 28),
  );

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () => Navigator.maybePop(context),
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.shade200,
                  ),
                  child: const Icon(Icons.chevron_left, color: kNavy),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Create Account',
                style: TextStyle(
                  color: kNavy,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 24),
              AppField(hint: 'Full Name', controller: _name),
              const SizedBox(height: 14),
              AppField(
                hint: 'Email Address',
                controller: _email,
                KeyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 14),
              AppField(
                hint: 'Phone Number',
                controller: _phone,
                KeyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 14),
              AppField(
                hint: 'Password',
                controller: _password,
                isPassword: true,
              ),
              const SizedBox(height: 14),
              AppField(
                hint: 'Confirm Password',
                controller: _confirm,
                isPassword: true,
              ),
              const SizedBox(height: 20),
              const Text(
                'Gender Preference',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              _genderSelector(),
              const SizedBox(height: 24),
              PrimaryButton(label: 'SIGN UP', onPressed: _submit),
              const SizedBox(height: 20),
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      'Or Sign Up With:',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _social(Icons.g_mobiledata, Colors.red),
                  _social(Icons.apple, Colors.black),
                  _social(Icons.facebook, const Color(0xFF1877F2)),
                ],
              ),
              const SizedBox(height: 24),
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.maybePop(context),
                  child: const Text.rich(
                    TextSpan(
                      text: 'Already have an account?',
                      children: [
                        TextSpan(
                          text: 'Log In',
                          style: TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

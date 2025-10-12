import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  // API error messages - using Map for cleaner code
  Map<String, String> _apiErrors = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register'),
        foregroundColor: Colors.white,
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  hintText: 'Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final String name = (value ?? '').trim();
                  if (name.isEmpty) return 'Enter a valid name';

                  // Show API error if exists
                  if (_apiErrors.containsKey('name')) {
                    return _apiErrors['name'];
                  }

                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  hintText: 'example@mail.com',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final String email = (value ?? '').trim();
                  if (email.isEmpty) return 'Email is required';
                  final bool isValid = RegExp(
                    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                  ).hasMatch(email);
                  if (!isValid) return 'Enter a valid email';

                  // Show API error if exists
                  if (_apiErrors.containsKey('email')) {
                    return _apiErrors['email'];
                  }

                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  hintText: 'Password',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final String password = (value ?? '').trim();
                  if (password.isEmpty) return 'Password is required';
                  if (password.length < 6) {
                    return 'Password must be at least 6 characters';
                  }

                  // Show API error if exists
                  if (_apiErrors.containsKey('password')) {
                    return _apiErrors['password'];
                  }

                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _confirmPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirm Password',
                  hintText: 'Confirm Password',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final String confirmPassword = (value ?? '').trim();
                  if (confirmPassword.isEmpty) {
                    return 'Enter a valid confirm password';
                  }
                  if (confirmPassword != _passwordController.text) {
                    return 'Passwords do not match';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone',
                  hintText: '+1234567890',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final String phone = (value ?? '').trim();
                  if (phone.isEmpty) return 'Phone number is required';
                  // Basic phone validation (digits, +, -, spaces, parentheses)
                  final bool isValid = RegExp(
                    r'^[\+]?[\d\s\-\(\)]+$',
                  ).hasMatch(phone);
                  if (!isValid) return 'Enter a valid phone number';
                  if (phone.length < 10) return 'Phone number too short';

                  // Show API error if exists
                  if (_apiErrors.containsKey('phone')) {
                    return _apiErrors['phone'];
                  }

                  return null;
                },
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(
                  labelText: 'Address',
                  hintText: 'Address',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final String address = (value ?? '').trim();
                  if (address.isEmpty) return 'Enter a valid address';

                  // Show API error if exists
                  if (_apiErrors.containsKey('address'))
                    return _apiErrors['address'];

                  return null;
                },
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  // Clear previous API errors
                  setState(() {
                    _apiErrors.clear();
                  });
                  if (_formKey.currentState!.validate()) {
                    try {
                      // Simulate API call
                      await _registerUser();
                    } catch (e) {
                      // Handle API errors
                      _handleApiErrors(e);
                    }
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Simulate API call
  Future<void> _registerUser() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Simulate API error (remove this in real implementation)
    throw {
      'email': 'Email already exists',
      'password': 'Password is too weak',
      'name': 'Name is required',
    };
  }

  // Handle API errors and update form fields
  void _handleApiErrors(dynamic error) {
    setState(() {
      if (error is Map<String, dynamic>) {
        // Convert all error values to String and store in _apiErrors
        _apiErrors = error.map((key, value) => MapEntry(key, value.toString()));
      } else {
        // Generic error
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $error')));
      }
    });

    // Trigger form validation to show errors
    _formKey.currentState?.validate();
  }
}

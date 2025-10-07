import 'package:flutter/material.dart';

class Day6InputScreen extends StatefulWidget {
  const Day6InputScreen({super.key});

  @override
  State<Day6InputScreen> createState() => _Day6InputScreenState();
}

class _Day6InputScreenState extends State<Day6InputScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  bool _newsletter = false;
  bool _notifications = false;
  double _experienceYears = 1;
  String _role = 'developer';
  DateTime? _dob;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime now = DateTime.now();
    final DateTime first = DateTime(now.year - 70);
    final DateTime last = DateTime(now.year + 1);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _dob ?? DateTime(now.year - 20, now.month, now.day),
      firstDate: first,
      lastDate: last,
    );
    if (picked != null) {
      setState(() => _dob = picked);
    }
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      final formData = {
        'name': _nameController.text,
        'email': _emailController.text,
        'dateOfBirth': _dob,
        'newsletter': _newsletter,
        'notifications': _notifications,
        'role': _role,
        'experienceYears': _experienceYears,
      };
      print(formData);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Form is valid and submitted!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Day 6: Input & Interaction'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Basic Form',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // Name
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  hintText: 'Enter your full name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Name is required';
                  }
                  if (value.trim().length < 3) {
                    return 'Name must be at least 3 characters';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),

              // Email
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
                  final bool isValid = RegExp(
                    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                  ).hasMatch(email);
                  if (!isValid) return 'Enter a valid email';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Date Picker
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _dob == null
                          ? 'Date of Birth: Not selected'
                          : 'Date of Birth: ${_dob!.day}/${_dob!.month}/${_dob!.year}',
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.date_range),
                    label: const Text('Pick Date'),
                  ),
                ],
              ),

              const Divider(height: 32),

              const Text(
                'Choices',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              // Switch & Checkbox
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Enable Notifications'),
                      value: _notifications,
                      activeThumbColor: Colors.white,
                      inactiveThumbColor: Colors.white,
                      activeTrackColor: const Color.fromARGB(
                        255,
                        118,
                        177,
                        224,
                      ),
                      inactiveTrackColor: const Color.fromARGB(
                        255,
                        206,
                        109,
                        104,
                      ),
                      onChanged: (v) => setState(() => _notifications = v),
                    ),
                  ),
                  Expanded(
                    child: CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Subscribe Newsletter'),
                      value: _newsletter,
                      onChanged: (v) =>
                          setState(() => _newsletter = v ?? false),
                    ),
                  ),
                ],
              ),

              // Radio group
              const SizedBox(height: 8),
              const Text('Select Role:'),
              Column(
                children: [
                  RadioGroup<String>(
                    groupValue: _role,
                    onChanged: (v) => setState(() => _role = v ?? 'developer'),
                    child: Row(
                      spacing: 12,
                      children: [
                        Expanded(
                          child: RadioListTile<String>(
                            title: const Text('Developer'),
                            value: 'developer',
                          ),
                        ),
                        Expanded(
                          child: RadioListTile<String>(
                            title: const Text('Designer'),
                            value: 'designer',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const Divider(height: 32),

              // Slider
              const Text('Years of Experience:'),
              Slider(
                value: _experienceYears,
                min: 0,
                max: 30,
                divisions: 30,
                label: _experienceYears.round().toString(),
                onChanged: (v) => setState(() => _experienceYears = v),
              ),

              const SizedBox(height: 12),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Submit'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        _formKey.currentState?.reset();
                        _nameController.clear();
                        _emailController.clear();
                        setState(() {
                          _newsletter = false;
                          _notifications = true;
                          _experienceYears = 1;
                          _role = 'developer';
                          _dob = null;
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                      ),
                      child: const Text('Reset'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

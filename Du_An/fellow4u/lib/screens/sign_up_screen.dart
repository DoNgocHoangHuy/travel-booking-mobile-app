import 'package:flutter/material.dart';
import 'dart:async';
import '../constants/api_constants.dart';
import '../services/api_service.dart';
import '../services/user_service.dart';
import '../theme.dart';

class SignUpScreen extends StatefulWidget {
const SignUpScreen({super.key});

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool isTraveler = true;
  bool isLoading = false;

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _countryController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  final _api = ApiService();
  final _userService = UserService();

  Future<void> _signUp() async {
    // Basic validation
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirm = _confirmPasswordController.text;

    if (password != confirm) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
      }
      return;
    }

    if (email.isEmpty || !email.contains('@')) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter a valid email')));
      }
      return;
    }

    if (password.length < 6) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password must be at least 6 characters')));
      }
      return;
    }

    setState(() => isLoading = true);

    try {
      // Wrap the API call with an explicit timeout to ensure the Future completes.
      final responseData = await _api
          .post(
        ApiConstants.authRegister,
        body: {
          'name': '${_firstNameController.text} ${_lastNameController.text}'.trim(),
          'email': email,
          'password': password,
          'role': isTraveler ? 'traveler' : 'guide',
          'location': _countryController.text,
        },
      )
          .timeout(ApiConstants.timeout + const Duration(seconds: 5));

      await _userService.setUserData(responseData);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registration successful!')));
        Navigator.pushReplacementNamed(context, '/explore');
      }
    } on ApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
      }
    } on TimeoutException catch (_) {
      // Explicit timeout handling in case ApiService didn't catch it for some reason
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request timed out. Please check your connection and try again.')));
      }
    } catch (e) {
      // Fallback to mock data when unexpected errors occur (backend offline)
      await _userService.setUserData({'_id': 'mock_user_id', 'token': 'mock_token'});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Mock Registration Successful! (Backend Unavailable)')),
        );
        Navigator.pushReplacementNamed(context, '/explore');
      }
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _countryController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 150,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppTheme.primaryColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sign Up', style: Theme.of(context).textTheme.displayMedium),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Radio(
                        value: true,
                        groupValue: isTraveler,
                        onChanged: (val) => setState(() => isTraveler = val as bool),
                        activeColor: AppTheme.primaryColor,
                      ),
                      const Text('Traveler'),
                      const SizedBox(width: 20),
                      Radio(
                        value: false,
                        groupValue: isTraveler,
                        onChanged: (val) => setState(() => isTraveler = val as bool),
                        activeColor: AppTheme.primaryColor,
                      ),
                      const Text('Guide'),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: TextField(controller: _firstNameController, decoration: const InputDecoration(labelText: 'First Name'))),
                      const SizedBox(width: 20),
                      Expanded(child: TextField(controller: _lastNameController, decoration: const InputDecoration(labelText: 'Last Name'))),
                    ],
                  ),
                  const SizedBox(height: 20),
                  TextField(controller: _countryController, decoration: const InputDecoration(labelText: 'Country')),
                  const SizedBox(height: 20),
                  TextField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email')),
                  const SizedBox(height: 20),
                  TextField(controller: _passwordController, obscureText: true, decoration: const InputDecoration(labelText: 'Password')),
                  const SizedBox(height: 20),
                  TextField(controller: _confirmPasswordController, obscureText: true, decoration: const InputDecoration(labelText: 'Confirm Password')),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _signUp,
                      child: isLoading 
                          ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                          : const Text('SIGN UP'),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(context, '/signin');
                      },
                      child: RichText(
                        text: const TextSpan(
                          text: 'Already have an account? ',
                          style: TextStyle(color: AppTheme.textLight),
                          children: [
                            TextSpan(text: 'Sign In', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}


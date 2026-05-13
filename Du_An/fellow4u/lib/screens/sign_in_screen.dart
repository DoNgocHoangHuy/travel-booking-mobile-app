import 'package:flutter/material.dart';
import '../constants/api_constants.dart';
import '../services/api_service.dart';
import '../services/user_service.dart';
import '../theme.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({Key? key}) : super(key: key);

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  final _api = ApiService();
  final _userService = UserService();

  Future<void> _signIn() async {
    setState(() => _isLoading = true);

    try {
      final responseData = await _api.post(
        ApiConstants.authLogin,
        body: {
          'email': _emailController.text,
          'password': _passwordController.text,
        },
      );

      await _userService.setUserData(responseData);
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/explore');
      }
    } on ApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
      }
    } catch (e) {
      // Fallback to mock data
      await _userService.setUserData({'_id': 'mock_user_id', 'token': 'mock_token'});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Mock Login Successful (Backend Unavailable)')),
        );
        Navigator.pushReplacementNamed(context, '/explore');
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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
              child: const SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Icon(Icons.location_on, color: Colors.white, size: 50),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sign In', style: Theme.of(context).textTheme.displayMedium),
                  const SizedBox(height: 8),
                  const Text('Welcome back, Yoo Jin', style: TextStyle(color: AppTheme.primaryColor, fontSize: 16)),
                  const SizedBox(height: 40),
                  TextField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email')),
                  const SizedBox(height: 20),
                  TextField(controller: _passwordController, obscureText: true, decoration: const InputDecoration(labelText: 'Password')),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/forgot_password');
                      },
                      child: const Text('Forgot Password', style: TextStyle(color: AppTheme.textLight)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _signIn,
                      child: _isLoading 
                          ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                          : const Text('SIGN IN'),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: Column(
                      children: [
                        const Text('or sign in with', style: TextStyle(color: AppTheme.textLight)),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(backgroundColor: Colors.blue.shade800, child: const Icon(Icons.facebook, color: Colors.white)),
                            const SizedBox(width: 20),
                            const CircleAvatar(backgroundColor: Colors.yellow, child: Icon(Icons.chat_bubble, color: Colors.black)),
                            const SizedBox(width: 20),
                            const CircleAvatar(backgroundColor: Colors.green, child: Icon(Icons.message, color: Colors.white)),
                          ],
                        ),
                        const SizedBox(height: 40),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacementNamed(context, '/signup');
                          },
                          child: RichText(
                            text: const TextSpan(
                              text: 'Don\'t have an account? ',
                              style: TextStyle(color: AppTheme.textLight),
                              children: [
                                TextSpan(text: 'Sign Up', style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                        ),
                      ],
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


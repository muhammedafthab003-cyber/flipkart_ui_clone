import 'package:flutter/material.dart';
import '../../main_screen.dart';
import 'sign_up_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _showPassword = false;

  final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  final RegExp mobileRegex = RegExp(r'^[0-9]{8,15}$'); 

  bool isValidEmail(String email) => emailRegex.hasMatch(email);

  bool isValidMobile(String mobile) => mobileRegex.hasMatch(mobile);

  void _handleLogin() {
    final input = _inputController.text.trim();
    final password = _passwordController.text;

    if (input.isEmpty) {
      _showSnackBar('Please enter mobile number or email');
      return;
    }

    final bool isEmail = input.contains('@');
    if (isEmail) {
      if (!isValidEmail(input)) {
        _showSnackBar('Please enter a valid email address');
        return;
      }
    } else {
      if (!isValidMobile(input)) {
        _showSnackBar('Please enter a valid mobile number (digits only, 8-15 characters)');
        return;
      }
    }

    if (password.isEmpty) {
      _showSnackBar('Please enter password');
      return;
    }
    if (password.length < 6) {
      _showSnackBar('Password must be at least 6 characters');
      return;
    }

    
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainScreen()),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    _inputController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 24.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
               SizedBox(height: 100),
              Image.asset(
                'assets/images/flipkart_logos.png',
                width: 300,
                height: 200,
                fit: BoxFit.contain,
              ),
               SizedBox(height: 30),
              TextField(
                controller: _inputController,
                keyboardType: TextInputType.emailAddress,
                decoration:  InputDecoration(
                  labelText: 'Enter mobile number or email',
                  border: OutlineInputBorder(),
                ),
              ),
               SizedBox(height: 20),
              TextField(
                controller: _passwordController,
                obscureText: !_showPassword,
                decoration: InputDecoration(
                  labelText: 'Enter password (min 6 characters)',
                  border:  OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _showPassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () => setState(() => _showPassword = !_showPassword),
                  ),
                ),
              ),
               SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: _handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:  Color.fromARGB(255, 60, 131, 245),
                  ),
                  child: const Text('Login',style: TextStyle(color: Colors.white),),
                ),
              ),
               SizedBox(height: 15),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>  SignUpScreen()),
                  );
                },
                child:  Text(
                  'New to Flipkart? Sign Up',
                  style: TextStyle(color: Colors.blueAccent),
                ),
              ),
               SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}







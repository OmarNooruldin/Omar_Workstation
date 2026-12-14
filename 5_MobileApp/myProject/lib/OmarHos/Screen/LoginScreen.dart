import 'package:flutter/material.dart';
import 'package:myproject/OmarHos/Screen/LandingScreen.dart';
import 'package:myproject/OmarHos/Service/AccountService.dart';

class Loginscreen extends StatefulWidget {
  final Widget? nextScreen;

  const Loginscreen({
    super.key,
    this.nextScreen,
  });

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {

  // Form Validation
  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  // Text Controllers
  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController passwordController =
  TextEditingController();

  // Account Service Object
  final Accountservice accountService = Accountservice();

  // Loading State
  bool isLoading = false;

  // Login Function
  Future<void> login() async {

    // Validate Form
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Close Keyboard
    FocusScope.of(context).unfocus();

    setState(() {
      isLoading = true;
    });

    try {

      // Call Login Service
      final result = await accountService.Login(
        emailController.text.trim(),
        passwordController.text,
      );

      if (!mounted) return;

      // Check API Response
      if (result['success'] == true) {

        Navigator.push(context, MaterialPageRoute(builder: (context) => Landingscreen(),));


        // Navigate after successful login
        final nextScreen = widget.nextScreen;

        if (nextScreen != null) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => nextScreen,
            ),
          );
        }

      } else {

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              result['message'] ?? 'Login failed',
            ),
            backgroundColor: Colors.red,
          ),
        );

      }

    } catch (error) {

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error.toString()),
          backgroundColor: Colors.red,
        ),
      );

    } finally {

      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }

    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Omar Hospital',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        backgroundColor: Colors.lightBlue,
        centerTitle: true,
      ),

      body: Container(

        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF4A90E2),
              Color(0xFF2A5298),
              Color(0xFF4A90E2),
            ],
          ),
        ),

        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(

              padding: const EdgeInsets.symmetric(
                horizontal: 24,
              ),

              child: Form(

                key: _formKey,

                child: Padding(
                  padding: const EdgeInsets.all(15),

                  child: Column(

                    mainAxisAlignment:
                    MainAxisAlignment.center,

                    children: [

                      // Hospital Icon
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(
                            alpha: 0.15,
                          ),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(
                              alpha: 0.3,
                            ),
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.local_hospital_rounded,
                          size: 56,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        'Welcome Back',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        'Sign in to continue to your account',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.white.withValues(
                            alpha: 0.85,
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Email TextFormField
                      TextFormField(

                        controller: emailController,

                        keyboardType:
                        TextInputType.emailAddress,

                        style: const TextStyle(
                          color: Colors.white,
                        ),

                        decoration: const InputDecoration(
                          labelText: 'Email',
                          labelStyle: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                          ),
                          prefixIcon: Icon(
                            Icons.email,
                            color: Colors.white,
                          ),
                        ),

                        validator: (value) {

                          if (value == null ||
                              value.trim().isEmpty) {
                            return 'Please Enter your Email';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      // Password TextFormField
                      TextFormField(

                        controller: passwordController,

                        obscureText: true,

                        style: const TextStyle(
                          color: Colors.white,
                        ),

                        decoration: const InputDecoration(
                          labelText: 'Password',
                          labelStyle: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                          ),
                          prefixIcon: Icon(
                            Icons.lock,
                            color: Colors.white,
                          ),
                        ),

                        validator: (value) {

                          if (value == null ||
                              value.trim().isEmpty) {
                            return 'Please Enter your Password';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 35),

                      // Login Button
                      SizedBox(

                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton(

                          onPressed: isLoading ? null : login,

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor:
                            const Color(0xFF2A5298),
                          ),

                          child: isLoading

                              ? const CircularProgressIndicator()

                              : const Text(
                            'Login',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
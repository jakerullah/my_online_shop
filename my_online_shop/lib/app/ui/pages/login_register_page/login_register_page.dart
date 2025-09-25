import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_online_shop/app/service/service.dart';
import 'package:my_online_shop/app/ui/global_widgets/costom_buttom.dart';
import 'package:my_online_shop/app/ui/global_widgets/costom_form_fild.dart';
import '../../../routes/app_pages.dart';

class LoginRegisterPage extends StatefulWidget {
  const LoginRegisterPage({super.key});

  @override
  State<LoginRegisterPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginRegisterPage> {
  final _formKey = GlobalKey<FormState>();
  bool rememberMe = false;
  final RxBool _isRegistering = false.obs;
  bool _obscurePassword = true;
  bool _obscureConformPassword = true;

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF42A5F5), Color(0xFF2196F3)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Obx(
            () => Container(
              width: MediaQuery.of(context).size.width * 0.8,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.person,
                        size: 60,
                        color: Color(0xFF757575),
                      ),
                      const SizedBox(height: 8),
                      _isRegistering.value
                          ? Text(
                            'Sign in',
                            style: TextStyle(
                              fontSize: 22,
                              color: Color(0xFF757575),
                            ),
                          )
                          : Text(
                            'Sign up',
                            style: TextStyle(
                              fontSize: 22,
                              color: Color(0xFF757575),
                            ),
                          ),
                      const SizedBox(height: 8),

                      CostomFormFild(
                        controller: _usernameController,
                        labelText: 'Username',
                        hintText: 'Enter your username',
                        prefixIcon: const Icon(Icons.person),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your username';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 8),

                      _isRegistering.value
                          ? CostomFormFild(
                            controller: _emailController,
                            labelText: 'Email',
                            hintText: 'Enter your email',
                            prefixIcon: const Icon(Icons.email),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email';
                              }
                              if (!GetUtils.isEmail(value)) {
                                return 'Please enter a valid email';
                              }
                              return null;
                            },
                          )
                          : SizedBox(),
                      const SizedBox(height: 8),
                      CostomFormFild(
                        controller: _passwordController,
                        labelText: 'Password',
                        hintText: 'Enter your password',
                        obscureText: _obscurePassword,
                        prefixIcon: const Icon(Icons.lock),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 8),
                      _isRegistering.value
                          ? CostomFormFild(
                            controller: _confirmPasswordController,
                            labelText: 'Conform Password',
                            hintText: 'Enter your Conform password',
                            obscureText: _obscureConformPassword,
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscureConformPassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscureConformPassword =
                                      !_obscureConformPassword;
                                });
                              },
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please confirm your password';
                              }
                              if (value != _passwordController.text) {
                                return 'Passwords do not match';
                              }
                              return null;
                            },
                          )
                          : const SizedBox(height: 0.0),
                      const SizedBox(height: 8),

                      /// Login button
                      SizedBox(
                        width: 100,
                        child: CostomButtom(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              if (_isRegistering.value) {
                                Service.register(
                                      _usernameController.text,
                                      _emailController.text,
                                      _passwordController.text,
                                    )
                                    .then((response) {
                                      // Handle registration logic
                                      Get.offNamed(Routes.bottomNavigation);
                                    })
                                    .catchError((error) {
                                      // Handle registration error
                                      Get.snackbar('Error', error.toString());
                                    });
                              } else {
                                Service.login(
                                      _usernameController.text,
                                      _passwordController.text,
                                    )
                                    .then((response) {
                                      // Handle login logic
                                      Get.offNamed(Routes.bottomNavigation);
                                    })
                                    .catchError((error) {
                                      // Handle login error
                                      Get.snackbar('Error', error.toString());
                                    });
                              }
                            }
                          },
                          text: _isRegistering.value ? 'Sign in' : 'Sign up',
                        ),
                      ),

                      /// Register link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _isRegistering.value
                                ? "Don't have an account?"
                                : "Already have an account?",
                            style: TextStyle(color: Color(0xFF757575)),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _isRegistering.value = !_isRegistering.value;
                                _usernameController.clear();
                                _passwordController.clear();
                                _emailController.clear();
                                _confirmPasswordController.clear();
                              });
                            },
                            child: Text(
                              _isRegistering.value ? "Sign up" : "Sign in",
                              style: const TextStyle(color: Color(0xFF1976D2)),
                            ),
                          ),
                        ],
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

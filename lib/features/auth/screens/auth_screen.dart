import 'package:amazon_clone_app/common/utils/loader_provider.dart';
import 'package:amazon_clone_app/common/widgets/custom_button.dart';
import 'package:amazon_clone_app/common/widgets/custom_loader.dart';
import 'package:amazon_clone_app/common/widgets/custom_textfield.dart';
import 'package:amazon_clone_app/constants/global_variables.dart';
import 'package:amazon_clone_app/features/auth/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

enum Auth { sigin, signup }

class AuthScreen extends StatefulWidget {
  static const String routeName = '/auth-screen';
  const AuthScreen({super.key});
  State<StatefulWidget> createState() {
    return _AuthScreen();
  }
}

class _AuthScreen extends State<AuthScreen> {
  Auth _auth = Auth.signup;
  final signUpFormKey = GlobalKey<FormState>();
  final signInFormKey = GlobalKey<FormState>();
  final AuthService authService = AuthService();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() async {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
  }

  // void signUp() async {
  //   authService.signUp(
  //     context: context,
  //     name: _nameController.text,
  //     email: _emailController.text,
  //     password: _passwordController.text,
  //   );
  // }

  // void logIn() {
  //   authService.logIn(
  //     context: context,
  //     email: _emailController.text,
  //     password: _passwordController.text,
  //   );
  // }

  Future<void> signUp() async {
    final loader = Provider.of<LoaderProvider>(context, listen: false);
    loader.showLoader();

    try {
      await authService.signUp(
        context: context,
        name: _nameController.text,
        email: _emailController.text,
        password: _passwordController.text,
      );
    } finally {
      loader.hideLoader();
    }
  }

  Future<void> logIn() async {
    final loader = Provider.of<LoaderProvider>(context, listen: false);
    loader.showLoader();

    try {
      await authService.logIn(
        context: context,
        email: _emailController.text,
        password: _passwordController.text,
      );
    } finally {
      loader.hideLoader();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: GlobalVariables.greyBackgroundCOlor,
        centerTitle: true,
        title: Image.asset('assests/images/amazon_in.png', height: 55),
      ),
      backgroundColor: GlobalVariables.greyBackgroundCOlor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome',
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.w500),
              ),
              ListTile(
                tileColor: _auth == Auth.signup
                    ? GlobalVariables.backgroundColor
                    : GlobalVariables.greyBackgroundCOlor,
                title: const Text(
                  'Create Account',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                leading: Radio(
                  value: Auth.signup,
                  activeColor: GlobalVariables.secondaryColor,
                  groupValue: _auth,
                  onChanged: (Auth? value) {
                    setState(() {
                      _auth = value!;
                    });
                  },
                ),
              ),
              if (_auth == Auth.signup)
                Container(
                  padding: const EdgeInsets.all(8),
                  color: GlobalVariables.backgroundColor,
                  child: Form(
                    key: signUpFormKey,
                    child: Column(
                      children: [
                        CustomTextfield(
                          controller: _nameController,
                          hintText: 'Name',
                        ),
                        SizedBox(height: 12),
                        CustomTextfield(
                          controller: _emailController,
                          hintText: 'Email',
                        ),
                        SizedBox(height: 12),
                        CustomTextfield(
                          controller: _passwordController,
                          hintText: 'Password',
                        ),
                        SizedBox(height: 12),
                        CustomButton(
                          text: 'Sign Up',
                          onTap: () {
                            if (signUpFormKey.currentState!.validate()) {
                              signUp();
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ListTile(
                tileColor: _auth == Auth.sigin
                    ? GlobalVariables.backgroundColor
                    : GlobalVariables.greyBackgroundCOlor,
                title: const Text(
                  'Sign-In',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                leading: Radio(
                  value: Auth.sigin,
                  activeColor: GlobalVariables.secondaryColor,
                  groupValue: _auth,
                  onChanged: (Auth? value) {
                    setState(() {
                      _auth = value!;
                    });
                  },
                ),
              ),
              if (_auth == Auth.sigin)
                Container(
                  padding: const EdgeInsets.all(8),
                  color: GlobalVariables.backgroundColor,
                  child: Form(
                    key: signInFormKey,
                    child: Column(
                      children: [
                        CustomTextfield(
                          controller: _emailController,
                          hintText: 'Email',
                        ),
                        SizedBox(height: 12),
                        CustomTextfield(
                          controller: _passwordController,
                          hintText: 'Password',
                        ),
                        SizedBox(height: 12),
                        CustomButton(
                          text: 'Sign In',
                          onTap: () {
                            if (signInFormKey.currentState!.validate()) {
                              logIn();
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 15),
              const CustomLoader(color: GlobalVariables.secondaryColor),
            ],
          ),
        ),
      ),
    );
  }
}

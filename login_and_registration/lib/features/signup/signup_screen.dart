import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc_deep_dive/app/router/routes.dart';
import 'package:flutter_bloc_deep_dive/app/widgets/custom_text_form_widget.dart';
import 'package:flutter_bloc_deep_dive/app/widgets/privacy_terms_checkbox.dart';
import 'package:flutter_bloc_deep_dive/app/widgets/responsive_layout.dart';
import 'package:flutter_bloc_deep_dive/utils/constants/assets.dart';
import 'package:flutter_bloc_deep_dive/utils/extensions/theme_extension.dart';
import 'package:flutter_bloc_deep_dive/utils/mixins/form_validation.dart';
import 'package:flutter_bloc_deep_dive/utils/theme/gap.dart';
import 'package:image_picker/image_picker.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  SignUpScreenState createState() => SignUpScreenState();
}

class SignUpScreenState extends State<SignUpScreen> with FormValidationMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isTermsAccepted = false;
  File? _image;
  final picker = ImagePicker();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _togglePasswordVisibility() {
    setState(() {
      _isPasswordVisible = !_isPasswordVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.blue, Colors.white],
              ),
            ),
          ),
          ResponsiveLayout(
            builder: (context, boxWidth, isLargeScreen) {
              return SingleChildScrollView(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: boxWidth),
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: theme.spacing.s32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: theme.sizing.s20),
                          Hero(
                            tag: 'logo',
                            child:
                                Image.asset(Assets.logo, width: 40, height: 40),
                          ),
                          Gap.h40,
                          Text(
                            'Welcome 👋🏻',
                            style: theme.textTheme.titleLarge!.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Let's get started...",
                            style: theme.textTheme.bodyLarge!.copyWith(
                              color:
                                  theme.colorScheme.onSurface.withOpacity(.7),
                            ),
                          ),
                          Gap.h32,
                          Form(
                            key: _formKey,
                            onChanged: () {},
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomTextFormWidget(
                                  controller: _nameController,
                                  labelText: 'Full Name',
                                  hintText: 'Please enter your full name',
                                  textInputAction: TextInputAction.next,
                                  validator: validateUserName,
                                ),
                                CustomTextFormWidget(
                                  controller: _emailController,
                                  labelText: 'Email',
                                  hintText: 'Please enter your email',
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                  validator: validateEmail,
                                ),
                                CustomTextFormWidget(
                                  controller: _mobileController,
                                  labelText: 'Mobile',
                                  hintText: 'Please enter your mobile number',
                                  keyboardType: TextInputType.phone,
                                  textInputAction: TextInputAction.next,
                                  validator: validateMobile,
                                ),
                                CustomTextFormWidget(
                                  controller: _passwordController,
                                  labelText: 'Password',
                                  hintText: 'Please enter your password',
                                  keyboardType: TextInputType.visiblePassword,
                                  textInputAction: TextInputAction.done,
                                  validator: validatePassword,
                                  obscureText: !_isPasswordVisible,
                                  suffix: SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: IconButton(
                                      icon: Icon(
                                        _isPasswordVisible
                                            ? Icons.visibility
                                            : Icons.visibility_off,
                                        color: theme.colorScheme.onSurface,
                                      ),
                                      iconSize: 20,
                                      padding: EdgeInsets.zero,
                                      onPressed: _togglePasswordVisibility,
                                    ),
                                  ),
                                ),
                                Gap.h16,
                                GestureDetector(
                                  onTap: _pickImage,
                                  child: _image != null
                                      ? Image.file(_image!, height: 100)
                                      : Container(
                                          height: 100,
                                          width: 100,
                                          decoration: BoxDecoration(
                                            border: Border.all(),
                                          ),
                                          child: const Icon(Icons.camera_alt),
                                        ),
                                ),
                                Gap.h16,
                                PrivacyTermsCheckbox(
                                  isTermsAccepted: _isTermsAccepted,
                                  onChanged: (value) {
                                    setState(() {
                                      _isTermsAccepted = value ?? false;
                                    });
                                  },
                                ),
                                Gap.h16,
                              ],
                            ),
                          ),
                          Gap.h16,
                          InkWell(
                            onTap: () {
                              const LoginRoute().replace(context);
                            },
                            child: Text(
                              "Sign In",
                              style: theme.textTheme.bodyLarge!.copyWith(
                                color: theme.colorScheme.primary,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

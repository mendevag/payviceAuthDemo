import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:payvice_auth/auth/components/back_btn.dart';
import 'package:payvice_auth/auth/components/custom_button.dart';
import 'package:payvice_auth/auth/components/custom_textField.dart';
import 'package:payvice_auth/auth/helpers/auth_helper.dart';
import 'package:payvice_auth/auth/login.dart';
import 'package:payvice_auth/auth/model/registerModel.dart';

class CreateUserScreen extends StatefulWidget {
  const CreateUserScreen({super.key});

  @override
  State<CreateUserScreen> createState() => _CreateUserScreenState();
}

class _CreateUserScreenState extends State<CreateUserScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isChecked = false;
  bool isLoading = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void handleRegister() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields',
          backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    setState(() {
      isLoading = true;
    });

    User model = User(
      username: nameController.text,
      email: emailController.text,
      password: passwordController.text,
    );

    
    String response = await AuthHelper.createUser(model);


    setState(() {
      isLoading = false;
    });

    if (response == '200' || response == '201') {
      // Clear text fields.
      nameController.clear();
      emailController.clear();
      passwordController.clear();
      
      Get.snackbar(
        'Success',
        'Registration successful',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        icon: const Icon(
          Icons.check,
          color: Colors.white,
        ),
      );

      Get.to(() => const LoginScreen());
    } else{
      Get.snackbar('Register Error', response.substring(27,46),
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color.fromARGB(255, 236, 240, 243),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leadingWidth:75,
          centerTitle: true,
          toolbarHeight: 60,
          leading: const BackBtn(),
          backgroundColor: const Color.fromARGB(255, 236, 240, 243),
          title: const Text(
            'PayVice',
            style: TextStyle(
                color: Color.fromARGB(255, 2, 94, 241),
                fontSize: 32,
                fontWeight: FontWeight.w600),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(
                right: 24.0, left: 24, top: 48, bottom: 48),
            child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 24),
                    const Text(
                      'Create an Account?',
                      style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w600,
                          wordSpacing: 0,
                          letterSpacing: 0,
                          color: Colors.black87),
                    ),
                    const SizedBox(height: 24),
                    CustomTextField(
                        label: "Name",
                        controller: nameController,
                        isObscure: false),
                    const SizedBox(height: 16),
                    CustomTextField(
                        label: "Email",
                        controller: emailController,
                        isObscure: false),
                    const SizedBox(height: 16),
                    CustomTextField(
                        label: "Password",
                        controller: passwordController,
                        isPassword: true,
                        isObscure: true),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Checkbox(
                            checkColor: Colors.blueAccent[700],
                            fillColor:
                                const WidgetStatePropertyAll(Colors.white10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6.0),
                            ),
                            value: isChecked,
                            onChanged: (value) {
                              setState(() {
                                isChecked = value!;
                              });
                            }),
                        const Text(
                          'I agree to the ',
                          style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                              fontWeight: FontWeight.w600),
                        ),
                        Text(
                          'Terms of Service',
                          style: TextStyle(
                              fontSize: 16,
                              color: Colors.blueAccent[700],
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    isLoading
                        ? CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.blueAccent[700]!),
                          )
                        : CustomButton(
                            actionText: 'Create account',
                            onPressed: () {
                              // Handle create account action
                              handleRegister();
                            }),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Already have an account? ',
                          style: TextStyle(
                              fontSize: 16,
                              color: Colors.black87,
                              fontWeight: FontWeight.w600),
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.offAll(() => const LoginScreen());
                          },
                          child: Text(
                            'Login',
                            style: TextStyle(
                                fontSize: 16,
                                color: Colors.blueAccent[700],
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 36,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.showSnackbar(
                              GetSnackBar(
                                title: 'You Just clicked the facebook Icon',
                                message: 'Action was successful!',
                                borderRadius: 16,
                                margin: const EdgeInsets.all(16),
                                backgroundColor: Colors.blue[900]!,
                                snackPosition: SnackPosition.TOP,
                                duration: const Duration(
                                    seconds: 2), // must add duration!
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(16),
                            ),
                            padding: const EdgeInsets.all(8.0),
                            child: Image.asset(
                              'images/face.png',
                              height: 30,
                              width: 30,
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 30,
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.showSnackbar(
                              GetSnackBar(
                                title: 'You Just clicked the Google Icon',
                                message: 'Action was successful!',
                                borderRadius: 16,
                                margin: const EdgeInsets.all(16),
                                backgroundColor: Colors.red[900]!,
                                snackPosition: SnackPosition.TOP,
                                duration: const Duration(
                                    seconds: 2), // must add duration!
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset(
                                'images/googleLogo.png',
                                height: 30,
                                width: 30,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 30,
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.showSnackbar(
                              const GetSnackBar(
                                title: 'You Just clicked the Apple Icon',
                                message: 'Action was successful!',
                                borderRadius: 16,
                                margin: EdgeInsets.all(16),
                                backgroundColor: Colors.black87,
                                snackPosition: SnackPosition.TOP,
                                duration:
                                    Duration(seconds: 2), // must add duration!
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.grey[100],
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset(
                                'images/apple.png',
                                height: 30,
                                width: 30,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                )),
          ),
        ));
  }
}

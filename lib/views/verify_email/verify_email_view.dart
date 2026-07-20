import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../notes/notes_view.dart';
import '../login/login_view.dart';

class VerifyEmailView extends StatefulWidget {
  const VerifyEmailView({super.key});

  @override
  State<VerifyEmailView> createState() => _VerifyEmailViewState();
}

class _VerifyEmailViewState extends State<VerifyEmailView> {
  bool isLoading = false;
  String? message;

  Future<void> checkVerification() async {
    setState(() {
      isLoading = true;
    });

    await FirebaseAuth.instance.currentUser?.reload();

    final user = FirebaseAuth.instance.currentUser;

    if (user != null && user.emailVerified) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>  NotesView(),
        ),
      );
    } else {
      setState(() {
        message = "Your email is not verified yet.";
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  Future<void> resendEmail() async {
    await FirebaseAuth.instance.currentUser?.sendEmailVerification();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Verification email sent again."),
      ),
    );
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginView(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.mark_email_read_outlined,
                    size: 100,
                    color: Colors.blue,
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Verify Your Email",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "We've sent a verification email.\n\nPlease verify your email before continuing.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 30),

                  if (message != null)
                    Text(
                      message!,
                      style: const TextStyle(color: Colors.red),
                    ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : checkVerification,
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("I've Verified My Email"),
                    ),
                  ),

                  const SizedBox(height: 15),

                  TextButton(
                    onPressed: resendEmail,
                    child: const Text("Resend Verification Email"),
                  ),

                  TextButton(
                    onPressed: logout,
                    child: const Text(
                      "Logout",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
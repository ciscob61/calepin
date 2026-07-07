import 'package:flutter/material.dart';
import 'register.dart';
import 'home.dart';

/// Écran de connexion de Calepin
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}


class _LoginState extends State<Login> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();


  @override
  void dispose() {

    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }



  void login() {

    // Pour l'instant :
    // la connexion sera liée à une base utilisateur plus tard.

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const Home(),
      ),
    );

  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,


      body: SafeArea(

        child: Padding(

          padding: const EdgeInsets.all(24),

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [


              const Text(
                "Calepin",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),


              const SizedBox(height: 40),



              TextField(

                controller: emailController,

                decoration: const InputDecoration(

                  labelText: "Email",

                  prefixIcon: Icon(
                    Icons.email_outlined,
                  ),

                  border: OutlineInputBorder(),

                ),

              ),



              const SizedBox(height: 16),



              TextField(

                controller: passwordController,

                obscureText: true,

                decoration: const InputDecoration(

                  labelText: "Mot de passe",

                  prefixIcon: Icon(
                    Icons.lock_outline,
                  ),

                  border: OutlineInputBorder(),

                ),

              ),



              const SizedBox(height: 24),



              SizedBox(

                width: double.infinity,

                height: 50,

                child: FilledButton(

                  onPressed: login,

                  child: const Text(
                    "Se connecter",
                  ),

                ),

              ),



              const SizedBox(height: 16),



              TextButton(

                onPressed: () {

                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder: (context) => const Register(),

                    ),

                  );

                },

                child: const Text(
                  "Créer un compte",
                ),

              )

            ],

          ),

        ),

      ),

    );

  }

}
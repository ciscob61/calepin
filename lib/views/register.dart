import 'package:flutter/material.dart';

import 'home.dart';



class Register extends StatefulWidget {

  const Register({super.key});


  @override
  State<Register> createState() => _RegisterState();

}



class _RegisterState extends State<Register> {


  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();



  @override
  void dispose() {

    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();

    super.dispose();

  }




  void createAccount() {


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

      appBar: AppBar(

        title: const Text(
          "Créer un compte",
        ),

      ),



      body: Padding(

        padding: const EdgeInsets.all(24),

        child: Column(

          children: [


            TextField(

              controller: nameController,

              decoration: const InputDecoration(

                labelText: "Nom",

                border: OutlineInputBorder(),

              ),

            ),



            const SizedBox(height:16),



            TextField(

              controller: emailController,

              decoration: const InputDecoration(

                labelText: "Email",

                border: OutlineInputBorder(),

              ),

            ),



            const SizedBox(height:16),



            TextField(

              controller: passwordController,

              obscureText:true,

              decoration: const InputDecoration(

                labelText:"Mot de passe",

                border:OutlineInputBorder(),

              ),

            ),



            const SizedBox(height:24),



            SizedBox(

              width:double.infinity,

              child:FilledButton(

                onPressed:createAccount,

                child:const Text(
                  "Créer mon compte",
                ),

              ),

            )

          ],

        ),

      ),

    );

  }

}
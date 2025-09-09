import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:firebase_projecr/main.dart';
import 'package:firebase_projecr/welcome_page.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
   TextEditingController _nameController =TextEditingController();
    TextEditingController _emailController =TextEditingController();
  TextEditingController _passwordController =TextEditingController();
  FirebaseAuth _auth =FirebaseAuth.instance;
  DatabaseReference _databaseReference = FirebaseDatabase.instance.ref().child("user",);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign up'),),
   
      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: "Enter Your name",
                labelText: "Name",
                border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20.0),
            borderSide: BorderSide(color: Colors.amber)
                ),
                prefixIcon: Icon(Icons.person)
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: _emailController,
              decoration: InputDecoration(
                hintText: "Enter Your Email",
                labelText: "Email",
                border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20.0),
            borderSide: BorderSide(color: Colors.amber)
                ),
                prefixIcon: Icon(Icons.person)
              ),
            ),
          ),
          SizedBox(height: 10.0,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: _passwordController,
              decoration: InputDecoration(
                hintText: "Enter Your Password",
                labelText: "Password",
                border: OutlineInputBorder(
borderRadius: BorderRadius.circular(20.0),
borderSide: BorderSide(color: Colors.amber)
              ),
                prefixIcon:Icon(Icons.lock) 
              ),
            ),
          ),
          Row(
             mainAxisAlignment: MainAxisAlignment.center,
            children: [
               
              TextButton(onPressed: () async{
                UserCredential userCredential = await _auth.createUserWithEmailAndPassword(email: _emailController.text, password: _passwordController.text);
                _databaseReference
                .push()
                .set({
                  "email": _emailController.text,
                  "password":_passwordController.text,
                })
                .then((res){
                  ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("User Registration: ${userCredential.user!.email}")));
              
                Navigator.push(
                  context, MaterialPageRoute(builder: (context){
                    return Welcome();
                  }));
                });  }, child:Text("Register")),
             
            ],
          ),
          
    ],  ),
    );
  }
}

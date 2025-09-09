import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_projecr/welcome_page.dart';
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: FirebaseOptions(apiKey: "AIzaSyAycO9h_4KC8cmO5TBTn5iTLI1Ulb05iXc", appId: "1:664063883572:android:31b98396c6362cd605cd61", messagingSenderId: "664063883572", projectId: "suganya1425", databaseURL: "https://suganya1425-default-rtdb.firebaseio.com/"));
  runApp(MyWidget());
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Welcome()
     
    );
  }
}
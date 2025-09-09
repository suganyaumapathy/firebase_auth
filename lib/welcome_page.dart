import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_projecr/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_projecr/signup_page.dart';
import 'package:package_info_plus/package_info_plus.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  TextEditingController _emailController =TextEditingController();
  TextEditingController _passwordController =TextEditingController();
  FirebaseAuth _auth=FirebaseAuth.instance;
   PackageInfo _packageInfo = PackageInfo(
    appName: 'Unknown',
    packageName: 'Unknown',
    version: 'Unknown',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
    installerStore: 'Unknown',
  );
  @override
  void initState() {
    super.initState();
    _initPackageInfo();
  }

  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = info;
    });
  }
  Widget build(BuildContext context) {
  
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextFormField(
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
            SizedBox(height: 10.0,),
            TextFormField(
              controller: _passwordController,
              decoration: InputDecoration(
                hintText: "Enter Your Password",
                labelText: "Password",
                border: OutlineInputBorder(),
                
              ),
            ),
            SizedBox(height: 10.0,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(onPressed: ()async{
                  try {
                    UserCredential userCredential =await _auth.signInWithEmailAndPassword(email: _emailController.text, password: _passwordController.text);
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
                      return Homescreen();
                    },),);
                   
                  }
                  on FirebaseAuthException catch(e){
                    if(e.code=="invalid-credential")(
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('The supplied auth credential is incorrect,malformed or expired')))
                    );
                else if (e.code=="invalid-email"){
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar
                    (content: Text('Invalid email'),)
                  );
                }
                  }
                  catch(e){
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('${e}')));
                  }
                }, child: Text("Login")),
                ElevatedButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context){
                    return Signup();
                  }));
                }, child: Text("SignUp"))
              ],
            ),
            Text('${_packageInfo.version} + ${_packageInfo.buildNumber}'),
            ],  ),
      ),
    );
  }
}
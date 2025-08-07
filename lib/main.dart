import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rive/rive.dart';
void main(){
   runApp(const MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}
class _MyAppState extends State<MyApp> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var riveUrl = "assets/login.riv";
  SMITrigger? failTrigger, successTrigger ;
  SMIBool? isChecking, isHandsUp;
  SMINumber? lookNum;
  StateMachineController? stateMachineController;
  Artboard? artboard;
  @override
  void initState() {
    rootBundle.load(riveUrl).then((value) {
      final file  = RiveFile.import(value);
      final art = file.mainArtboard;
      stateMachineController  = StateMachineController.fromArtboard(
          art,
          "Login Machine"
      );
      if(stateMachineController != null){
        art.addController(stateMachineController!);
        stateMachineController!.inputs.forEach((element){
          if (element.name == "isChecking")
            isChecking = element as SMIBool;
          else if (element.name == "isHandsUp")
            isHandsUp = element as SMIBool;
          else if (element.name == "trigSuccess")
            failTrigger = element as SMITrigger;
          else if (element.name == "numLook")
            lookNum = element as SMINumber;
        });
      }
      setState(() {
        artboard = art;
      });
    });
    super.initState();
  }
  void lookAround (){
    isChecking?.change(true);
    isHandsUp?.change(false);
    lookNum?.change(0);
  }
  void moveEye(value){
    lookNum?.change(value.length.toDouble());
  }
  void handsUpOnEyes(){
    isHandsUp?.change(true);
    isChecking?.change(false);
  }
  void isLoginClick(){
    isChecking?.change(false);
    isHandsUp?.change(false);
    if(emailController.text =='email' && passwordController.text == 'password'){
      successTrigger?.fire();
    }else{
      failTrigger?.fire();
    }
    setState(()  {

    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            centerTitle: true,
            title: const Text(
                "Rive",
              style: TextStyle(
                color: Colors.black,
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if(artboard != null)
                    SizedBox(
                      height: 300,
                      width: 500,
                      child: Rive(artboard: artboard!),
                    ),
                  Padding(
                    padding: EdgeInsets.all(15),
                    child: Container(
                      alignment: Alignment.center,
                      width: 400,
                      height: 80,
                      padding: EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.black)
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(15),
                        child: TextFormField(
                          onChanged: ((value) => moveEye(value)),
                          onTap: lookAround,
                          controller: emailController,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                          ),
                          decoration: InputDecoration(
                            labelText: "Email",
                            hintText: "Email",
                            focusColor: Colors.white,
                            labelStyle: TextStyle(
                              color: Colors.white,
                              fontSize: 18
                            )
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                    child: Container(
                      alignment: Alignment.center,
                      width: 400,
                      height: 80,
                      padding: EdgeInsets.only(bottom: 10),
                      margin:  EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.black)
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(15),
                        child: TextFormField(
                          onTap: handsUpOnEyes,
                          obscureText: true,
                          controller: passwordController,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                          ),
                          decoration: InputDecoration(
                              labelText: "Password",
                              hintText: "Password",
                              focusColor: Colors.white,
                              labelStyle: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18
                              )
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20,),
                  MaterialButton(
                      onPressed: (){},
                    child: Text(
                        "Not having account ? Sign Up",
                      style: TextStyle(
                        color: Colors.deepPurple,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  Container(
                    height: 50,
                    width: 300,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.black)
                    ),
                    child: MaterialButton(
                        onPressed: (){
                          isLoginClick();
                        },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color:Colors.deepPurple,
                          fontSize: 30,
        
                        ),
                      ),
                    ),
                  )
                ],
            ),
           ),
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

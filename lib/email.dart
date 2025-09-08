import 'dart:ui';

import 'package:flutter/material.dart';

class cvb extends StatefulWidget {
  const cvb({super.key});

  @override
  State<cvb> createState() => _cvbState();
}

class _cvbState extends State<cvb> {


  final ghoost = GlobalKey<FormState>();
  bool the = false;


  TextEditingController ctrl1 = TextEditingController();
  TextEditingController ctrl2 = TextEditingController();

  cop(){
    setState(() {
      ctrl1.text.isNotEmpty && ctrl2.text.isNotEmpty ? the = true : the = false;
    });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
            height: double.infinity,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                  image: AssetImage("assets/img/sv.jpg"), fit: BoxFit.fill),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: Container(
                      height: 300, width: 300,
                      decoration: BoxDecoration(
                        border: Border.all(),
                        image: DecorationImage
                          (image: AssetImage("assets/img/dog.jpg"), fit: BoxFit.fill),
                      ),
                      child: ClipRRect(
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 03,sigmaY: 03),
                          child: Form(
                              key: ghoost,
                              child: Column(
                                  children: [
                                    SizedBox(
                                      height: 100,
                                    ),
                                    TextFormField(
                                      controller: ctrl1,
                                      onChanged: (i){
                                        cop();
                                      } ,
                                      validator: (input){
                                        if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(input!))
                                        {
                                          return "PLs enter valid mail";
                        
                                        }
                                        return null;
                                      },
                                      decoration:InputDecoration(
                                        prefixIcon: Icon(Icons.mail),
                                        hintText: "enter your mail",
                                        border: OutlineInputBorder(),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: TextFormField(
                                        controller: ctrl2,
                                        onChanged: (i){
                                          cop();
                                        },
                                        validator: (input){
                                          if (!RegExp(r'^(?=.?[A-Z])(?=.?[a-z])(?=.?[0-9])(?=.?[!@#\$&*~]).{8,}$').hasMatch(input!))
                                          {
                                            return "please enter valid password";
                                          }
                        
                                        },
                                        obscureText: !the,
                                        decoration: InputDecoration(
                                          prefixIcon: Icon(Icons.password),
                                          suffixIcon: IconButton(onPressed: (){setState(() {
                                            the=!the;
                                          });
                                          },icon: Icon(the? Icons.visibility: Icons.visibility_off)),
                                          hintText: "enter password",
                                          border: OutlineInputBorder(),
                        
                        
                                        ),
                                      ),                               ),
                                    Visibility(
                                        visible: the,
                                        child: ElevatedButton(onPressed: (){
                                          if(ghoost.currentState!.validate()){
                                          }

                                          Navigator.push(
                                              context, MaterialPageRoute(builder: (context)=>cvb()));
                        
                        
                        
                                        }, child: Text("login"), )),
                                  ]
                              )
                          ),
                        ),
                      )
                  ),
                ),
              ],
            )

        )
        );
    }


}
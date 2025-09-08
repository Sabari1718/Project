import 'package:flutter/material.dart';


class qwe extends StatefulWidget {
  const qwe({super.key});

  @override
  State<qwe> createState() => _qweState();
}

class _qweState extends State<qwe> {
  final tom = GlobalKey<FormState>();
  bool right =false;

  

  TextEditingController ctrl1 = TextEditingController();
  TextEditingController ctrl2 = TextEditingController();
  TextEditingController ctrl3 = TextEditingController();
  TextEditingController ctrl4 = TextEditingController();

  cool(){
    setState(() {

    });
    ctrl1.text.isNotEmpty && ctrl2.text.isNotEmpty && ctrl3.text.isNotEmpty &&
        ctrl4.text.isNotEmpty ? right = true: right = false;
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        body: Form(
            key :tom,
            child: Column(
              children: [
                SizedBox(
                    height: 50
                ),
                TextFormField(
                  controller: ctrl1,
                  onChanged: (i){
                    cool();

                  },
                  validator: (input){
                    if(input==null||input.isEmpty||input.length<3){
                      return "please enter valid name";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.person),
                      hintText: "Enter name",
                      border: OutlineInputBorder()
                  ),
                ),
                TextFormField(
                  controller: ctrl2,
                  onChanged: (i){
                    cool();
                  },
                  validator: (input){
                    if (!RegExp(r'^(?=.?[A-Z])(?=.?[a-z])(?=.?[0-9])(?=.?[!@#\$&*~]).{8,}$').hasMatch(input!))
                    {
                      return "please enter valid password";
                    }

                  },
                  obscureText: !right,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.password),
                    suffixIcon: IconButton(onPressed: (){setState(() {
                      right=!right;
                    });
                    },icon: Icon(right? Icons.visibility: Icons.visibility_off)),
                    hintText: "Enter password",
                    border: OutlineInputBorder(),
                  ),

                ),
                TextFormField(controller: ctrl3,
                  onChanged: (i){
                    cool();
                  } ,
                  validator: (input){
                    if(!RegExp(r"^(?=.*?[1+9]).{10,}$").hasMatch(input!))
                    {
                      return "Pls enter valid number";

                    }
                    return null;
                  },
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.phone),
                      hintText: "Enter phone number",
                      border: OutlineInputBorder()
                  ),

                ),
                TextFormField(
                  controller: ctrl4,
                  onChanged: (i){
                    cool();
                  } ,
                  validator: (input){
                    if(!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(input!))
                    {
                      return "PLs enter valid mail";

                    }
                    return null;
                  },
                  decoration: InputDecoration(
                      prefixIcon: Icon(Icons.mail),
                      hintText: "Enter Email",
                      border: OutlineInputBorder()
                  ),
                ),
                Visibility(
                    visible: right,
                    child: ElevatedButton(onPressed: (){
                      if(tom.currentState!.validate()){
                      }



                    }, child: Text("login"), )),
              ],

            )),
        );
    }
}
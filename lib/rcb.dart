import 'package:flutter/material.dart';

class vali extends StatefulWidget {
  const vali({super.key});

  @override
  State<vali> createState() => _valiState();
}

class _valiState extends State<vali> {


  final the = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:Form(
          key: the,
          child:
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                    decoration: InputDecoration(

                        hintText: "enter your name",
                        border: OutlineInputBorder()
                    ),
                    validator:(input){
                      if(input!.isEmpty || input == null)
                      {
                        return "name is valid";
                      }
                      return null;
                    }
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(

                    hintText: "enter your phone number",
                    border: OutlineInputBorder(),

                  ),
                  validator: (input){
                    if(!RegExp( r"(^(?:[+0]9)?[0-9]{10,12}$)").hasMatch(input!))
                    {
                      return " enter valid phone number";
                    }
                    return null;
                  },


                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(

                    hintText: "enter your email ",
                    border: OutlineInputBorder(),

                  ),
                  validator: (input){
                    if(!RegExp( r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(input!))
                    {
                      return " enter valid email";
                    }
                    return null;
                  },


                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  decoration: InputDecoration(
                    
                    hintText: "enter your password",
                    border: OutlineInputBorder(),


                  ),
                  validator: (input){
                    if(!RegExp(r'^(?=.?[A-Z])(?=.?[a-z])(?=.?[0-9])(?=.?[!@#\$&*~]).{8,}$').hasMatch(input!))
                    {
                      return " enter valid password";
                    }
                    return null;
                  },


                ),
              ),
              SizedBox(height:100,),
              SizedBox(width:100,height:80,child: ElevatedButton(onPressed: (){
                if(the.currentState!.validate()){
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("ok success"),));
                }
              }, child:Text("ok")))
            ],
          ),)

        );
    }
}
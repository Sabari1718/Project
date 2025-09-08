import 'package:flutter/material.dart';


class bmi extends StatefulWidget {
  const bmi({super.key});

  @override
  State<bmi> createState() => _bmiState();
}

class _bmiState extends State<bmi> {
  TextEditingController ctrlheight=TextEditingController();
  TextEditingController ctrlweight=TextEditingController();


  double _Bmi = 0.0;
  String _bmistatus = "";

  ok() {
    final height = double.tryParse(ctrlheight.text) ?? 0.0;
    final weight= double.tryParse(ctrlweight.text) ?? 0.0;


    if (weight > 0 && height > 0) {
      setState(() {
        _Bmi = weight / ((height / 100) * (height / 100));
        _bmistatus = _viewStatus(_Bmi);
      });

      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("BMI calculator)"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("BMI: ${_Bmi.toStringAsFixed(2)}"),
                Text("Category: $_bmistatus"),

              ],
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              ),
            ],
          );
        },
      );
    }
  }
  String _viewStatus(double Bmi){
    if(Bmi<18.5)
      return"UnderWeight";
    else if(Bmi<24.9)
      return "Normal";
    else if (Bmi <29.9)
      return "Overweight";

    else return "obses";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Center(child: Text("BMI Calculator",style: TextStyle(color: Colors.black,fontSize: 30,fontWeight: FontWeight.bold),)),

        ),
        body:
        Column(
          children: [SizedBox(height: 150,),
            Center(
              child: Container(
                height: 300,
                width: 350,
                decoration: BoxDecoration(
                    color: Colors.lightBlueAccent
                ),
                child:
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          SizedBox(height: 20,),
                          TextFormField(
                            controller: ctrlheight,
                            decoration: InputDecoration(
                                labelText: "ENTER THE HEIGHT",
                                labelStyle: TextStyle(color: Colors.black),
                                border: OutlineInputBorder()
                            ),
                          ),
                          SizedBox(height: 20,),
                          TextFormField(
                            controller: ctrlweight,
                            decoration: InputDecoration(
                                labelText: "ENTER THE WEIGHT",
                                labelStyle: TextStyle(color: Colors.black),
                                border: OutlineInputBorder()


                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [SizedBox(height: 20,),
                        ElevatedButton(onPressed: (){
                          ok();
                        }, child:Text("Calculate the bmi"))
                      ],
                    ),

                  ],
                ),


              ),
            )
          ],
        ),

        );
    }
}
import 'package:flutter/material.dart';

class calcu extends StatefulWidget {
  const calcu({super.key});

  @override
  State<calcu> createState() => _calcuState();
}
String val1= "",val2="",optr="";
bool click = false;

TextEditingController ctrl = TextEditingController();
class _calcuState extends State<calcu> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:Column(
            children: [
              TextFormField(controller: ctrl,),
              SizedBox(height: 40,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(onPressed: (){
                    if(click)
                    {
                      val2 = "AC";
                      ctrl.text =  val2;
                    }else
                    {
                      val1 = "Ac";
                      ctrl.text =  val1;
                    }
                  }, child: Text("AC")),
                  ElevatedButton(onPressed: (){
                    if(click)
                    {
                      val2 = "%";
                      ctrl.text =  val2;
                    }else
                    {
                      val1 = "%";
                      ctrl.text =  val1;
                    }
                  }, child: Text("%")),
                  ElevatedButton(onPressed: (){

                  }, child: Icon(Icons.backspace_outlined)),
                  ElevatedButton(onPressed: (){
                    ctrl.text = "/";
                    optr ="/";
                    click = true;
                  }, child: Text("/")),

                ],
              ),
              Column(children: [
                SizedBox(
                  height: 40,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(onPressed: (){
                        if(click)
                        {
                          val2 += "7";
                          ctrl.text =  val2;
                        }else
                        {
                          val1 += "7";
                          ctrl.text =  val1;
                        }
                      }, child: Text("7")),
                      ElevatedButton(onPressed: (){
                        if(click)
                        {
                          val2 += "8";
                          ctrl.text =  val2;
                        }else
                        {
                          val1 += "8";
                          ctrl.text =  val1;
                        }

                      }, child: Text("8")),
                      ElevatedButton(onPressed: (){
                        if(click)
                        {
                          val2 += "9";
                          ctrl.text =  val2;
                        }else
                        {
                          val1 += "9";
                          ctrl.text =  val1;
                        }
                      }, child: Text("9")),
                      ElevatedButton(onPressed: (){
                        ctrl.text = "*";
                        optr ="*";
                        click = true;

                      }, child: Text("*"))
                    ],
                  ),
                ),
                Column(children: [
                  SizedBox(
                    height: 40,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(onPressed: (){
                          if(click)
                          {
                            val2 += "4";
                            ctrl.text =  val2;
                          }else
                          {
                            val1 += "4";
                            ctrl.text =  val1;
                          }
                        }, child: Text("4")),
                        ElevatedButton(onPressed: (){
                          if(click)
                          {
                            val2 += "5";
                            ctrl.text =  val2;
                          }else
                          {
                            val1 += "5";
                            ctrl.text =  val1;
                          }
                        }, child: Text("5")),
                        ElevatedButton(onPressed: (){
                          if(click)
                          {
                            val2 += "6";
                            ctrl.text =  val2;
                          }else
                          {
                            val1 += "6";
                            ctrl.text =  val1;
                          }
                        }, child: Text("6")),
                        ElevatedButton(onPressed: (){
                          ctrl.text = "-";
                          optr ="-";
                          click = true;
                        }, child: Text("-"))
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      SizedBox(
                        height: 40,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ElevatedButton(onPressed: (){
                              if(click)
                              {
                                val2 += "1";
                                ctrl.text =  val2;
                              }else
                              {
                                val1 += "1";
                                ctrl.text =  val1;
                              }
                            }, child: Text("1")),
                            ElevatedButton(onPressed: (){
                              if(click)
                              {
                                val2 += "2";
                                ctrl.text =  val2;
                              }else
                              {
                                val1 += "2";
                                ctrl.text =  val1;
                              }
                            }, child: Text("2")),
                            ElevatedButton(onPressed: (){
                              if(click)
                              {
                                val2 += "3";
                                ctrl.text =  val2;
                              }else
                              {
                                val1 += "3";
                                ctrl.text =  val1;
                              }
                            }, child: Text("3")),
                            ElevatedButton(onPressed: (){
                              ctrl.text = "+";
                              optr ="+";
                              click = true;
                            }, child: Text("+"))
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          SizedBox(
                            height: 40,
                            child:Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                              children: [
                                ElevatedButton(onPressed: (){
                                  if(click)
                                  {
                                    val2 += "00";
                                    ctrl.text =  val2;
                                  }else
                                  {
                                    val1 += "00";
                                    ctrl.text =  val1;
                                  }
                                }, child: Text("00")),
                                ElevatedButton(onPressed: (){
                                  if(click)
                                  {
                                    val2 += "0";
                                    ctrl.text =  val2;
                                  }else
                                  {
                                    val1 += "0";
                                    ctrl.text =  val1;
                                  }
                                }, child: Text("0")),
                                ElevatedButton(onPressed: (){
                                  if(click)
                                  {
                                    val2 = ".";
                                    ctrl.text =  val2;
                                  }else
                                  {
                                    val1 = ".";
                                    ctrl.text =  val1;
                                  }
                                }, child: Text(".")),
                                ElevatedButton(onPressed: (){
                                  if(optr == "+")
                                  {
                                    int a = int.parse(val1);
                                    int b = int.parse(val2);

                                    int res = a+b;

                                    ctrl.text = res.toString();

                                  }else if(optr == "-"){
                                    int a = int.parse(val1);
                                    int b = int.parse(val2);

                                    int res = a-b;

                                    ctrl.text = res.toString();

                                  }else if(optr == '*'){
                                    int a = int.parse(val1);
                                    int b = int.parse(val2);

                                    int res = a*b;

                                    ctrl.text = res.toString();

                                  }else if(optr=="/"){
                                    double a = double.parse(val1);
                                    double b = double.parse(val2);

                                    double res = a/b;
                                    ctrl.text = res.toString();

                                  }
                                }, child: Text("="))
                              ],
                            ),
                          )
                        ],
                      )
                    ],

                  )
                ],

                )
              ],

              )

            ],
            ),
        );
    }
}
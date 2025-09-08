import 'package:flutter/material.dart';
import 'package:qwe/email.dart';

class mko extends StatelessWidget {
  const mko ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage("img/nat.jpg"),fit: BoxFit.fill)
                      ),
                    ),
                  ),
                  Container(
                    height: 150,
                    width: 150,
                    decoration: BoxDecoration(
                        image: DecorationImage(image: AssetImage("img/nat.jpg"),fit: BoxFit.fill)
                    ),
                  ),
                ],
              ),
              Container(
                height: 100,
                width: 200,
                decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage("img/nat.jpg"),fit: BoxFit.fill)
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 100,
                  width: 200,
                  decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("img/nat.jpg"),fit: BoxFit.fill)
                  ),
                ),
              ),
              TextFormField(
                decoration: InputDecoration(

                  icon: Icon(Icons.person),

                  hintText: "Enter name",
                  border: OutlineInputBorder(

                  ),
                ),
              ),
              TextFormField(
                decoration: InputDecoration(
                  icon: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Icon(Icons.person),
                  ),
                  hintText: "login",
                  border: OutlineInputBorder(

                  )

                ),
              ),
              ElevatedButton(onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const cvb()),
                );
              }, child: Text("ok")),

              GestureDetector(
                onTap: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const cvb()),
                  );
                },

                child: Container(
                  height: 300,width: 100,color: Colors.red,
                ),
              )


            ],
          ),
        ),



    );
    }
}
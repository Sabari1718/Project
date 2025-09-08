import 'package:flutter/material.dart';
import 'package:qwe/screen/crud.dart';


class Items1 extends StatefulWidget {
  const Items1({super.key});

  @override
  State<Items1> createState() => _ItemsState();
}

class _ItemsState extends State<Items1> {
  TextEditingController sabari = TextEditingController();
  TextEditingController sabari2 = TextEditingController();
  List a = [];

  List<int> toIntList() {
    return a.map((e) => int.tryParse(e) ?? 0).toList();
  }

  int getMin(List<int> list) => list.reduce((a, b) => a < b ? a : b);
  int getMax(List<int> list) => list.reduce((a, b) => a > b ? a : b);

  List<int> getAscending(List<int> list) {
    List<int> temp = List.from(list);
    temp.sort();
    return temp;
  }

  List<int> getDescending(List<int> list) {
    List<int> temp = getAscending(list);
    return temp.reversed.toList();
  }

  @override
  Widget build(BuildContext context) {
    List<int> intList = toIntList();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            TextFormField(
              controller: sabari,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "ENTER NUMBER",

              ),
            ),
            ElevatedButton(
                onPressed: () {
                  setState(() {
                    a.add(sabari.text);
                    sabari.clear();
                  });
                },
                child: const Text("OK")),
            SizedBox(
              height: 400,
              child: ListView.builder(
                itemCount: a.length,
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => nmbv  ()));
                    },
                    child: Card(
                      elevation: 9,
                      child: ListTile(
                        title: Text(a[index]),
                        trailing: SizedBox(
                          width: 200,
                          child: Row(
                            children: [
                              TextButton(
                                  onPressed: () {
                                    showDialog(
                                        context: context,
                                        builder: (context) {
                                          return AlertDialog(
                                            title: TextFormField(
                                              controller: sabari2,
                                            ),
                                            actions: [
                                              TextButton(
                                                  onPressed: () {
                                                    setState(() {
                                                      a[index] = sabari2.text;
                                                      sabari2.clear();
                                                      Navigator.pop(context);
                                                    });
                                                  },
                                                  child: const Text("update")),
                                              const Icon(Icons.update)
                                            ],
                                          );
                                        });
                                  },
                                  child: const Text("edit")),
                              const Icon(Icons.edit),
                              TextButton(
                                  onPressed: () {
                                    setState(() {
                                      a.removeAt(index);
                                    });
                                  },
                                  child: const Text("delete")),
                              const Icon(Icons.delete)
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (intList.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultPage(
                        min: getMin(intList),
                        max: getMax(intList),
                        ascending: getAscending(intList),
                        descending: getDescending(intList),
                      ),
                    ),
                  );
                }
              },
              child: const Text("Show Min/Max"),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  final int min;
  final int max;
  final List<int> ascending;
  final List<int> descending;

  const ResultPage({
    super.key,
    required this.min,
    required this.max,
    required this.ascending,
    required this.descending,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("Results")),
        body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Minimum: $min", style: const TextStyle(fontSize: 18)),
                Text("Maximum: $max", style: const TextStyle(fontSize: 18)),
                Text("Ascending: ${ascending.join(', ')}",
                    style: const TextStyle(fontSize: 18)),
                Text("Descending: ${descending.join(', ')}",
                    style: const TextStyle(fontSize: 18)),
              ],
            ),
            ),
        );
    }
}
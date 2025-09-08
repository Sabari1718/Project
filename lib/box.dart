import 'package:flutter/material.dart';

class item extends StatefulWidget {
  const item({super.key});

  @override
  State<item> createState() => _itemsState();
}

class _itemsState extends State<item> {
  TextEditingController raja = TextEditingController();
  TextEditingController raja2 = TextEditingController();
  List a = [];

  List<int> toIntList() {
    List<int> intList = [];
    for (int i = 0; i < a.length; i++) {
      int value = int.tryParse(a[i]) ?? 0;
      intList.add(value);
    }
    return intList;
  }

  int getMin(List<int> list) {
    int min = list[0];
    for (int i = 1; i < list.length; i++) {
      if (list[i] < min) {
        min = list[i];
      }
    }
    return min;
  }

  int getMax(List<int> list) {
    int max = list[0];
    for (int i = 1; i < list.length; i++) {
      if (list[i] > max) {
        max = list[i];
      }
    }
    return max;
  }

  List<int> getAscending(List<int> list) {
    List<int> temp = List.from(list);
    for (int i = 0; i < temp.length; i++) {
      for (int j = i + 1; j < temp.length; j++) {
        if (temp[i] > temp[j]) {
          int t = temp[i];
          temp[i] = temp[j];
          temp[j] = t;
        }
      }
    }
    return temp;
  }

  List<int> getDescending(List<int> list) {
    List<int> temp = getAscending(list);
    List<int> desc = [];
    for (int i = temp.length - 1; i >= 0; i--) {
      desc.add(temp[i]);
    }
    return desc;
  }

  @override
  Widget build(BuildContext context) {
    List<int> intList = toIntList();
    List<int> ascList = [];
    List<int> descList = [];
    int min = 0;
    int max = 0;

    if (intList.isNotEmpty) {
      ascList = getAscending(intList);
      descList = getDescending(intList);
      min = getMin(intList);
      max = getMax(intList);
    }

    return Scaffold(
        body: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(18.0),
                  child: TextFormField(
                    controller: raja,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "ENTER NUMBER",
                    ),
                  ),
                ),
                ElevatedButton(
                    onPressed: () {
                      setState(() {
                        a.add(raja.text);
                        raja.clear();
                      });
                    },
                    child: Text("OK")),
                Container(
                  height: 400,
                  child: ListView.builder(
                    itemCount: a.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Card(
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
                                                controller: raja2,
                                              ),
                                              actions: [
                                                TextButton(
                                                    onPressed: () {
                                                      setState(() {
                                                        a[index] = raja2.text;
                                                        raja2.clear();
                                                        Navigator.pop(context);
                                                      });
                                                    },
                                                    child: Text("update")),
                                                Icon(Icons.update)
                                              ],
                                            );
                                          });
                                    },
                                    child: Text("edit")),
                                Icon(Icons.edit),
                                TextButton(
                                    onPressed: () {
                                      setState(() {
                                        a.removeAt(index);
                                      });
                                    },
                                    child: Text("delete")),
                                Icon(Icons.delete)
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Show Min/Max Dialog Button
                ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("Numbers"),
                          content: intList.isEmpty
                              ? Text("No numbers available")
                              : Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Minimum : $min"),
                              Text("Maximum : $max"),
                              Text("Ascending : ${ascList.join(', ')}"),
                              Text("Descending : ${descList.join(', ')}"),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("Close"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Text("Show Min/Max"),
                ),
              ],
            ),
            ),
        );
    }
}
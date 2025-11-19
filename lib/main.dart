import 'package:flutter/material.dart';

void main() => runApp(Experiment7());

class Experiment7 extends StatefulWidget {
  @override
  _Experiment7State createState() => _Experiment7State();
}

class _Experiment7State extends State<Experiment7> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("Experiment 7: Forms & Validation")),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  decoration: InputDecoration(labelText: "Enter Name"),
                  validator: (value) =>
                      value!.isEmpty ? "Required Field" : null,
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => _formKey.currentState!.validate(),
                  child: Text("Submit"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

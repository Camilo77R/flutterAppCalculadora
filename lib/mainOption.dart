import 'package:flutter/material.dart';
import 'package:flutter_application_1/add.dart';
import 'package:flutter_application_1/calculadora.dart';
import 'package:flutter_application_1/division.dart';
import 'package:flutter_application_1/registro.dart';

class Menuoption extends StatefulWidget {
  const Menuoption({super.key});

  @override
  State<Menuoption> createState() => _MenuoptionState();
}

class _MenuoptionState extends State<Menuoption> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('operaciones aritmeticas login y register'),
        backgroundColor: Colors.orange[300],
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          SizedBox(height: 16),
          Image.network('https://picsum.photos/300/200'),
          SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              child: ListTile(
                title: Text('suma '),
                leading: Icon(Icons.add),
                trailing: Icon(Icons.arrow_circle_right_outlined),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Add()),
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 16),
          Card(
            child: ListTile(
              title: Text('división'),
              leading: Icon(Icons.percent),
              trailing: Icon(Icons.arrow_circle_right_outlined),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Division()),
                );
              },
            ),
          ),
          SizedBox(height: 16),
          Card(
            child: ListTile(
              title: Text('calculadora'),
              leading: Icon(Icons.add),
              trailing: Icon(Icons.arrow_circle_right_outlined),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Calculadora()),
                );
              },
            ),
          ),

          SizedBox(height: 16),
          
          Card(
  child: ListTile(
    title: Text('registro'),
    leading: Icon(Icons.person_add),
    trailing: Icon(Icons.arrow_circle_right_outlined),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const RegisterPage()),
      );
    },
  ),
),


          SizedBox(height: 16),
          Card(
            child: ListTile(
              title: Text('login'),
              leading: Icon(Icons.add),
              trailing: Icon(Icons.arrow_circle_right_outlined),
            ),
          )
        ],
      ),
    );
  }
}

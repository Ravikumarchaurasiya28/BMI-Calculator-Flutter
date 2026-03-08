import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0)
            )
          ),
        ),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var weight = TextEditingController(), height = TextEditingController();
  var result = "", bgColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('BMI Calculator'),
      ),
      body: Container(
        color: bgColor,
        child: Center(
          child: Container(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('BMI', style: TextStyle(fontSize: 32, color: Colors.white),),
                Container(
                  width: 300,
                  child: TextField(
                    controller: weight,
                    decoration: InputDecoration(
                      hintText: 'Enter weight in Kg.',
                      prefixIcon: Icon(Icons.line_weight),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                SizedBox(height: 21,),
                Container(
                  width: 300,
                  child: TextField(
                    controller: height,
                    decoration: InputDecoration(
                      hintText: 'Enter Your Height in cm.',
                      prefixIcon: Icon(Icons.height),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ),
                SizedBox(height: 21,),
                ElevatedButton(onPressed: () {
                  var ht = height.text.toString();
                  var wt = weight.text.toString();

                  if(ht == '' || wt == '') {
                    setState(() {
                      result = "Fill Both Info!";
                    });
                  } else {
                    double h = double.parse(ht);
                    double w = double.parse(wt);
                    h  /= 100;
                    double bmi = w / (h * h);
                    if(bmi < 18) {
                      setState(() {
                        bgColor = Colors.red.shade200;
                        result = "Under Weight!";
                      });
                    } else if(bmi >= 18 && bmi <= 25) {
                      setState(() {
                        bgColor = Colors.green.shade200;
                        result = "Fit!";
                      });
                    } else {
                      setState(() {
                        bgColor = Colors.orange.shade200;
                        result = "Over Weight!";
                      });
                    }
                  }
                }, child: Text('Calculate', style: TextStyle(fontSize: 24, color: Colors.white),)),
                SizedBox(height: 21,),
                Text(result, style: TextStyle(fontSize: 32, color: Colors.white, fontWeight: FontWeight.w700),)
              ],
            ),
          ),
        ),
      )
    );
  }
}

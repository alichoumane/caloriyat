
import 'package:flutter/material.dart';
import 'showResultPage.dart';
import 'user.dart';

class UserInfoPage extends StatefulWidget {
  const UserInfoPage({super.key});

  @override
  State<UserInfoPage> createState() => _UserInfoPageState();
}

class _UserInfoPageState extends State<UserInfoPage> {
  final TextEditingController _controllerWeight = TextEditingController();
  final TextEditingController _controllerHeight = TextEditingController();
  int _age = 20;
  String _gender = "male";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text('User information'),
          backgroundColor: Colors.blue,
          centerTitle: true,
      ),
      body: Center(
          child:Column(
        children: [
          const SizedBox(height: 10.0,),
          SizedBox(width: 250.0, height: 50.0,
          child: TextField(
            controller: _controllerWeight,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
                border: OutlineInputBorder(),
              hintText: 'Enter your weight in KG'
            ),
          ),),
          const SizedBox(height: 10.0,),
          SizedBox(width: 250.0, height: 50.0,
            child: TextField(
              controller: _controllerHeight,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter your height in cm'
              ),
            ),),
          const SizedBox(height: 10.0,),
          ElevatedButton(
              onPressed: showBMI,
              child: Text("Get my BMI", style: TextStyle(fontSize: 25.0),)),
          const SizedBox(height: 40.0,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Gender:",  style: TextStyle(fontSize: 25.0),),
              Radio(value: "male", groupValue: _gender, onChanged: (String? v){
                setState(() {
                  _gender = v as String;
                });
              }),
              const Text("Male",  style: TextStyle(fontSize: 25.0),),
              Radio(value: "female", groupValue: _gender, onChanged: (String? v){
                setState(() {
                  _gender = v as String;
                });
              }),
              const Text("Female",  style: TextStyle(fontSize: 25.0),),
            ],
          ),
          const SizedBox(height: 10.0,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Age:", style: TextStyle(fontSize: 25.0),),
              Slider(value: _age.toDouble(), min: 10, max: 100,
                  onChanged: (double? val){ setState(() {
                    _age = val!.round();
                  });}),
              Text('$_age years', style: TextStyle(fontSize: 25.0),)
            ],
          ),
          const SizedBox(height: 10.0,),
          ElevatedButton(
              onPressed: showCalories,
              child: Text("How much should I eat?", style: TextStyle(fontSize: 25.0),)),
        ],
      )),
    );
  }

  void showBMI(){
    try {
      double weight = double.parse(_controllerWeight.text);
      double height = double.parse(_controllerHeight.text);

      User user = User(weight, height);

      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => ShowResultPage(showBMI: true),
        settings: RouteSettings(arguments: user)
        )
      );

    }catch(e){print(e);}
  }

  void showCalories(){
    try {
      double weight = double.parse(_controllerWeight.text);
      double height = double.parse(_controllerHeight.text);

      User user = User.createFullUser(weight, height, this._gender, this._age);

      Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => ShowResultPage(showBMI: false),
              settings: RouteSettings(arguments: user)
          )
      );

    }catch(e){print(e);}
  }
}

import 'package:flutter/material.dart';
import 'user.dart';

class ShowResultPage extends StatelessWidget {
  final String resultImage = 'assets/caloriyat.jpg';
  final bool showBMI;
  String result = "";
  ShowResultPage({super.key, required this.showBMI});

  @override
  Widget build(BuildContext context) {
    User user = ModalRoute.of(context)!.settings.arguments as User;
    if(showBMI){
      result = user.getBMIMessage();
    }
    else
      result = user.getCaloriesMessage();

    return Scaffold(
      appBar: AppBar(
        title: Text('Result'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 30.0,),
            Image.asset(resultImage, width: 350,),
            const SizedBox(height : 20.0),
            Text(result,
            style: TextStyle(fontSize: 30.0),),
          ],
        ),
      ),
    );
  }
}

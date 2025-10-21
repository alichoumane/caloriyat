import 'package:flutter/material.dart';
import 'userInfoPage.dart';

class Home extends StatelessWidget {
  final String welcomeImage = 'assets/caloriyat.jpg';
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Caloriyat"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          children: [
            SizedBox(height: 30.0,),
            Image.asset(welcomeImage, width: 350,),
            SizedBox(height: 10.0,),
            ElevatedButton(
                onPressed: (){
                  Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (context) => UserInfoPage()
                    )
                  );
                },
                child: Text("Start", style: TextStyle(fontSize: 40.0),))
          ],
        ),
      ),
    );
  }
}

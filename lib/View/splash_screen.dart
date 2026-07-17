import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_covid_app/View/world_states.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin{
  late final AnimationController _controller = AnimationController(vsync: this,duration: Duration(seconds: 3))..repeat();
 @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 5), () => Navigator.push(context, MaterialPageRoute(builder: (context) => WorldStatesScreen())));

  }

  @override
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();
    super.dispose();
    
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children:  [
            AnimatedBuilder(animation: _controller,child: Container(
              height: 200,
              width: 200,
              child: Center(child: Image(image: AssetImage('images/virus.png'),),
              ),
            ) ,builder: (context, child){
              return Transform.rotate(angle: _controller.value * 2 * pi,child: child,);
            },),
            SizedBox(height: MediaQuery.of(context).size.height * 0.1,),
            Center(child:Text('Covid-19\nTracker App',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),textAlign: TextAlign.center,)),

          ],
        ),
      ),
    );
  }
}
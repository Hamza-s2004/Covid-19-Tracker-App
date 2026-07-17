import 'package:flutter/material.dart';
import 'package:flutter_covid_app/View/world_states.dart';

class DetailScreen extends StatefulWidget {
  String name, image, totalCases, totalDeaths, totalRecovered, active, critical, todayRecovered;
  DetailScreen({super.key,
    required this.name,
    required this.image,
    required this.totalCases,
    required this.totalDeaths,
    required this.totalRecovered,
    required this.active,
    required this.critical,
    required this.todayRecovered
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(widget.name),centerTitle: true,),
    body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.topCenter,
          children: [
            Card(
              margin: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.05),
              child: Padding(
                padding: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.067,),
        
                child: Column(
                  
                  children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.06,),
                  ReusableRow(title: 'Total Cases', value: widget.totalCases),
                  ReusableRow(title: 'Total Deaths', value: widget.totalDeaths),
                  ReusableRow(title: 'Total Recovered', value: widget.totalRecovered),
                  ReusableRow(title: 'Active', value: widget.active),
                  ReusableRow(title: 'Critical', value: widget.critical),
                  ReusableRow(title: 'Today Recovered', value: widget.todayRecovered),
                
                ],),
              )
            ),
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(widget.image),
            )
          ],
        )
      ],
    )
    );
  }
}
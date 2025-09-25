import 'package:flutter/material.dart';

class GalleryPage extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('Gallery'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
        body: Center(
          child: Image.network(
            'https://i.ticketsmarter.com/music-story/2ff41fb5-c91f-11e6-8bdd-682583232656/5dc3e7d4-c91f-11e6-8bdd-682583232656.jpg',


            height: 100,
            width: 100,
          ),

        )    );
  }
}

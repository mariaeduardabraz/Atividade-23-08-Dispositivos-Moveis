import 'package:flutter/material.dart';

class Module2Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Módulo 2'),
          bottom: TabBar(
            tabs: [
              Tab(text: 'Tab 1'),
              Tab(text: 'Tab 2'),
              Tab(text: 'Tab 3'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Center(child: Text('Conteúdo Tab 1')),
            Center(child: Text('Conteúdo Tab 2')),
            Center(child: Text('Conteúdo Tab 3')),
          ],
        ),
      ),
    );
  }
}

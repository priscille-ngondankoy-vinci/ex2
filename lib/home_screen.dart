import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import './property.dart';
import './property_row.dart';


class _HomeScreen extends  StatefulWidget {




  @override
  State<_HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<_HomeScreen> {

  var showAllProperties = true;


  void _toggleMode() => setState(() => showAllProperties = !showAllProperties);
  @override
  @override
  Widget build(BuildContext context) {
    final displayedProperties = [
      for (final property in defaultProperties)
        if (showAllProperties) property
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact list"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: Icon(showAllProperties ? Icons.star_border : Icons.star),
            onPressed: _toggleMode,
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: SizedBox(
            width: 512.0,
            child: ListView.builder(
              itemCount: displayedProperties.length,
              itemBuilder: (context, index) =>
                  PropertyRow(property: displayedProperties[index]),
            ),
          ),
        ),
      ),
    );
  }
}
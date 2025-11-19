import 'package:flutter/material.dart';
import 'package:learn_providerstate/listmap_provider.dart';
import 'package:provider/provider.dart';

class AddData extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Note")),
      body: Center(
        child: IconButton(
          onPressed: () {
            context.read<ListmapProvider>().addData({
              "name": "Rahul",
              "contact": "9053639898",
            });
          },
          icon: Icon(Icons.add),
        ),
      ),
    );
  }
}

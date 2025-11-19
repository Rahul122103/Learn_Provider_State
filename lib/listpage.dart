import 'package:flutter/material.dart';
import 'package:learn_providerstate/add_data.dart';
import 'package:learn_providerstate/listmap_provider.dart';
import 'package:provider/provider.dart';

class Listpage extends StatelessWidget {
  const Listpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("List Data")),
      body: Consumer<ListmapProvider>(
        builder: (ctx, provider, __) {
          var alldata = provider.getData();

          return alldata.isNotEmpty
              ? ListView.builder(
                  itemCount: alldata.length,
                  itemBuilder: (_, index) {
                    return ListTile(
                      title: Text("${alldata[index]['name']}"),
                      subtitle: Text("${alldata[index]['contact']}"),
                      trailing: SizedBox(
                        width: 100,
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                context.read<ListmapProvider>().updateData({
                                  "name": "Updated value",
                                  "contact": "9053639800",
                                }, index);
                              },
                              icon: Icon(Icons.edit),
                              color: Colors.green,
                            ),
                            IconButton(
                              onPressed: () {
                                context.read<ListmapProvider>().deletData(
                                  index,
                                );
                              },
                              icon: Icon(Icons.delete),
                              color: Colors.red,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )
              : Center(child: Text("Please click on + button to get data"));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddData()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

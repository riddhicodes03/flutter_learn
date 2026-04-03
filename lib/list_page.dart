import 'package:flutter/material.dart';
import 'package:flutter_provider/list_map_provider.dart';
import 'package:flutter_provider/settings_page.dart';
import 'package:provider/provider.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List Page'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'settings') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SettingsPage()),
                );
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: 'settings', child: Text('Settings')),
            ],
          ),
        ],
      ),
      body: Consumer<ListMapProvider>(
        builder: (ctx, provider, __) {
          var allData = provider.getData();
          return allData.isEmpty
              ? Text('Empty')
              : ListView.builder(
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Text(allData[index]['contact'].toString()),
                        Text(allData[index]['name']),
                      ],
                    );
                  },
                  itemCount: allData.length,
                );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<ListMapProvider>().addData({
            'contact': 6001434480,
            'name': 'Riddhi Sundar Sahu',
          });
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

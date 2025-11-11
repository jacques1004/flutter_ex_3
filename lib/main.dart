import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Music {
  String name;
  String creator;
  Music({required this.name, required this.creator});
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Music> playlist = [
    Music(name: "Adangaatha Asuran", creator: "A R Rahuman"),
    Music(name: "Vengamavan", creator: "Hiphop Tamizha"),
    Music(name: "Ethir Neechal", creator: "Anirudh RaviChander"),
    Music(name: "Enkeyoo Partha Mayakam", creator: "Yuvan Shankar Raja"),
    Music(name: "Pookkal pookkum Tharunam", creator: "G V Prakash"),
    Music(name: "Ennamo Yeadho", creator: "Harris Jayaraj"),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Music Playlist",
      home: Scaffold(
        appBar: AppBar(
          title: Text('MUSIC PLAYLIST'),
          backgroundColor: Colors.blue,
        ),
        body: ListView.builder(
          itemCount: playlist.length,
          itemBuilder: (context, index) {
            final Music = playlist[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(child: Text(Music.name[0])),
                  title: Text(Music.name),
                  subtitle: Text(Music.creator),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Your Music Playlist'),
                          content: Text(
                            "\"${Music.name}\" has been added to your playlist",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('Ok'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text('Add'),
                  ),
                  onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${Music.name} is added"),
                          duration: Duration(seconds: 3),
                        )
                      );
                    },

                ),
                Divider(color: Colors.black,)
              ],
            );
          },
        ),
        
      ),
    );
  }
}
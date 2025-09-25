import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Whatsapp discussion',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: buildListDiscussion(100),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {},
        child: Icon(Icons.comment, color: Colors.white),
      ),
    );
  }

  Widget buildListDiscussion(int nombre) {
    return ListView.builder(
      itemCount: nombre,
      itemBuilder: (context, index) {
        return ListTile(
          //leading
          leading: getAvatar(index),
          //title
          title: Text("User $index"),
          //subtitle
          subtitle: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [Icon(Icons.check), Text("dernier message $index")],
          ),
          //trailling
          trailing: buildTrailing(index),
        );
      },
    );
  }

  //méthode getAvatar renvoie une image dans un CircleAvar généré
  //avec la plateforme unsplash
  CircleAvatar getAvatar(int index) {
    return CircleAvatar(
      radius: 30,
      backgroundImage: NetworkImage(
        "https://randomuser.me/api/portraits/men/$index.jpg",
      ),
    );
  }

  //la méthode buildTrailing construit les trois éléments en empilant
  // une colonne suivie d’un Text et d’une ligne le tout encapsulé
  //dans un SizedBox pour augmenter la taille du trailer.

  Widget buildTrailing(int index) {
    var msgTime =
        "${DateTime.now().hour}:${(DateTime.now().minute - index) % 60}";
    return SizedBox(
      width: 50,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          //texte de l'heure
          Text(msgTime, style: TextStyle(color: Colors.grey, fontSize: 10)),
          //attribut le reste de l'espace aux icones du bas
          Flexible(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.volume_off, size: 10),
                //badge de nbre de message
                CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.green,
                  child: Text(
                    "${index + 10}",
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

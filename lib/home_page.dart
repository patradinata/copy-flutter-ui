import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      bottomNavigationBar: BottomNavigationBar(items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
            icon: Icon(Icons.save), label: 'Tersimpan'), //BookMark
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'My-Profile'),
      ]),
      body: SafeArea(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 150,
                width: double.infinity,
                color: const Color.fromARGB(255, 225, 119, 14),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Container(
                            alignment: Alignment.topLeft,
                            height: 46,
                            width: 46,
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                    image: NetworkImage(
                                        "https://images.search.yahoo.com/search/images;_ylt=Awrg0R7SEJhndD0HBDSJzbkF;_ylu=c2VjA3NlYXJjaARzbGsDYnV0dG9u;_ylc=X1MDOTYwNjI4NTcEX3IDMgRmcgNtY2FmZWUEZnIyA3A6cyx2OmksbTpzYi10b3AEZ3ByaWQDBG5fcnNsdAMwBG5fc3VnZwMwBG9yaWdpbgNpbWFnZXMuc2VhcmNoLnlhaG9vLmNvbQRwb3MDMARwcXN0cgMEcHFzdHJsAzAEcXN0cmwDMjUEcXVlcnkDcHJvZmlsZSUyMHBpY3R1cmUlMjByb3VuZCUyMGpwZwR0X3N0bXADMTczODAxOTA4MQ--?p=profile+picture+round+jpg&fr=mcafee&fr2=p%3As%2Cv%3Ai%2Cm%3Asb-top&ei=UTF-8&x=wrt#id=7&iurl=https%3A%2F%2Fwww.mockofun.com%2Fwp-content%2Fuploads%2F2019%2F12%2Fcircle-profile-pic-768x730.jpg&action=click")),
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(
                                    color: Colors.white,
                                    style: BorderStyle.solid,
                                    width: 2)),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            "Halo Patra, Selamat Datang! 🤙",
                            style: GoogleFonts.poppins(
                                fontSize: 16, color: Colors.white),
                          )
                        ],
                      ),
                      Container(
                          alignment: Alignment.topRight,
                          child: Icon(
                            Icons.notifications_active,
                            color: Colors.white,
                            size: 33,
                          ))
                    ],
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Container(
                    height: 60,
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: Color(0xFFF5F5F7),
                        borderRadius: BorderRadius.circular(30)),
                    child: TextField(
                      cursorHeight: 20,
                      autofocus: false,
                      decoration: InputDecoration(
                          hintText: "Cari Toko kopi favorit di sekitarmu!",
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.grey,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(30))),
                    ),
                  ),
                ),
              ])
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Container(
                      width: 50,
                      height: 60,
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/kopi-anget.png",
                            width: 30,
                            height: 30,
                          ),
                          SizedBox(
                            height: 12,
                          ),
                          Text(
                            "Tubruk",
                            style: GoogleFonts.poppins(fontSize: 12),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                Category(ImagePath: "assets/kopi-anget.png", title: "Tubruk"),
                Category(ImagePath: "assets/cuf-coffe.png", title: "Ice"),
                Category(ImagePath: "assets/kedai-kopi.png", title: "Kedai"),

                // Category(),
                // Category(),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Text("Tempat Favorit ☕️",
                style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black)),
          ),
          SizedBox(
            width: double.infinity,
            height: 210,
            child: Stack(
              children: [
                Card(
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  elevation: 10,
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 130,
                        child: Image.asset("assets/3.jpg", fit: BoxFit.cover),
                      )
                    ],
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 20,
                  child: SizedBox(
                    height: 65,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Kopi Kenangan Senja",
                            style: GoogleFonts.poppins(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(
                          height: 6,
                        ),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.yellow),
                            SizedBox(width: 20),
                            Text("4.8"),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      )),
    );
  }
}

class Category extends StatelessWidget {
  final String ImagePath;
  final String title;
  const Category({
    super.key,
    required this.ImagePath,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Container(
          width: 50,
          height: 60,
          child: Column(
            children: [
              Image.asset(
                ImagePath,
                width: 30,
                height: 30,
              ),
              SizedBox(
                height: 13,
              ),
              Text(
                title,
                style: GoogleFonts.poppins(fontSize: 12),
              )
            ],
          ),
        ),
      ),
    );
  }
}

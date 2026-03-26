import 'package:flutter/material.dart';

class MinistriesPage extends StatefulWidget{
  const MinistriesPage ({super.key});
  
  @override
  State<MinistriesPage> createState() => MinistriesPageState();

}

class MinistriesPageState extends State<MinistriesPage> {
  int selectedIndex = -1;

  @override
  Widget build (BuildContext context) {
    return Scaffold(
      //appbar
      appBar: AppBar(
        title: const Text('Ministries', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
        foregroundColor: Colors.black,
        backgroundColor: const Color.fromARGB(255, 119, 181, 231),
        actions: [
          Padding(padding: const EdgeInsets.only(right: 12),
            child: Row(
              children: [

                TextButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/home');
                  },
                  icon: Icon(Icons.home_outlined, color: Colors.black, size: 20),
                  label: const Text(
                    'Home',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ),

                const SizedBox(width: 6),

                TextButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/events');
                  },
                  icon: const Icon(Icons.event_outlined, color: Colors.black, size: 20),
                  label: const Text(
                    'Events',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ),

                const SizedBox(width: 6,),

                TextButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/gallery');
                  },
                  icon: const Icon(Icons.photo_outlined, color: Colors.black, size: 20),
                  label: const Text(
                    'Gallery',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ),
                
                const SizedBox(width: 6),

                TextButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(context, '/profile');
                  },
                  icon: const Icon(Icons.person_outlined, color: Colors.black, size: 20),
                  label: const Text(
                    'About Us',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ),
              ],
            ),
          )
        ], // action
      ),

      //body
      body: SingleChildScrollView(
        child: Padding(padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Ministries', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            const Text('Discover and be a part of a minsitry.', style: TextStyle(color: Colors.black54)),

            const SizedBox(height: 30),

      
            
            Row(
              children: [
                Expanded(
                  child: SizedBox(height: 120, child: buildCard(0, Icons.music_note_outlined,'Worship Ministry', 'Leads the church in praising and glorifying God through music, songs, and heartfelt worship.'))
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(height: 120, child: buildCard(1, Icons.book_outlined ,'Christian Educataion', 'Leads the church in studying the word of God'))
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: SizedBox(height:120, child: buildCard(2, Icons.home_work_outlined ,'Discipleship Ministry', 'Helps believers grow spiritually by guiding them in God’s Word and Christian living.'))
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(height: 120, child: buildCard(3, Icons.handshake_outlined, 'Prayer Ministry', 'Supports the church through intercession, lifting up needs and seeking God’s guidance.'))
                ),  
              ],
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: SizedBox(height: 120, child: buildCard(4, Icons.share_outlined, 'Evangelism Ministry', 'Shares the gospel to the unbelievers.'))
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(height: 120, child: buildCard(5, Icons.money_outlined, 'Stewardship Ministry', 'Handles the Financial Aspect of the church'))
                )
              ],
            )
          
          ],
        ),
        
        ),
      ),
      

    );

    
  }
  Widget buildCard(int index, IconData mIcon, String title, String description) {
    bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          if (selectedIndex == index) {
            selectedIndex = -1;
          } else {
            selectedIndex = index;
          }    
        });
      },
      child: Card(
        color: isSelected ? Colors.blue[100] : const Color.fromARGB(255, 218, 222, 255),
        child: Padding(padding: const EdgeInsets.all(20),
          child: isSelected ? Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(mIcon, size: 20, color: Colors.blueGrey),
                const SizedBox(width: 12),
                Expanded(child: Text(
                          description,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      )
              ],
            ),
          ) : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                    Icon(mIcon, size: 20, color: Colors.blueGrey),
                    const SizedBox(width: 12),
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
          ),
        ),
      ),
    );
  }
}
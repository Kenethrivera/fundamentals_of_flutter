import 'package:flutter/material.dart';


class ProfilePage extends StatelessWidget{
  const ProfilePage ({super.key});

  @override
  Widget build (BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us', style: TextStyle(fontWeight: FontWeight(500), fontSize: 24)),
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
                  icon: const Icon(Icons.home_outlined, color: Colors.black, size: 20),
                  label: const Text(
                    'Home',
                    style: TextStyle(color: Colors.black, fontSize: 18),
                  ),
                ),

                const SizedBox(width: 6,),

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
                    Navigator.pushNamed(context, '/ministries');
                  },
                  icon: const Icon(Icons.groups_outlined, color: Colors.black, size: 20),
                  label: const Text(
                    'Ministries',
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
            ],

          ),
          )
        ],
      ),

      body: SingleChildScrollView(
        child: Padding
          (padding: const EdgeInsets.all(30),
           child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color.fromARGB(255, 209, 201, 201), width: 1),
                    image: const DecorationImage(image: AssetImage('assets/images/church_logo.png'), fit: BoxFit.cover),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              
              const Center(
                child: Text('Adelina Christian Church', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ),

              const SizedBox(height: 10),

              const Center(
                child: Text(
                  'A Christ Centered church committed to worship, discipleship, prayer, and service.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54
                  ),
                ),
              ),
              
              const SizedBox(height: 30),

              Row(
                children: [
                  Expanded(
                    child: infoCard('Mission', 'To glorify God by making disciples, nurturing believers, and sharing the Gospel with love and faithfulness.'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: infoCard('Vision', 'To become a growing community of believers that reflects Christ and impacts lives for His kingdom.'),
                  ),
                  const SizedBox(width: 16),
                  Expanded(child: infoCard(
                    'Service Schedule',
                    'Sunday Worship Service – 9:00 AM\n'
                        'Midweek Prayer Meeting – Thursday, 6:00 PM',
                  ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(child: infoCard(
                      'Contact Information',
                      'Location: Adelina Subdivision\n'
                      'Email: adelinachristianchurch@gmail.com',
                    ),
                  )
                  
                ],
              ),
            ],
            

           ),
          ),
      ),
      

      //body
    );
  }

  Widget infoCard(String title, String content) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          
          ),

          const SizedBox(height: 10),

          Text(content, style: TextStyle(fontSize: 14, height: 1.5, color: Colors.black87)),
        ],
        

          

      ),),
    );
  }
}
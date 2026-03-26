import "package:flutter/material.dart";

class GalleryPage extends StatelessWidget{
  const GalleryPage ({super.key});
  
  @override
  Widget build (BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galleries', style: TextStyle(fontSize: 24, fontWeight: FontWeight(500))),
        foregroundColor: Colors.black,
        backgroundColor: const Color.fromARGB(255, 119, 181, 231),
        actions: [
          Padding(padding: const EdgeInsets.only(right: 12),
          child: Row (
            children: [
              TextButton.icon(onPressed: () {
                Navigator.pushNamed(context, '/home');
              }, 
              icon: const Icon(Icons.home_outlined, color: Colors.black, size: 20,),
              label: const Text('Home', style: TextStyle(color: Colors.black, fontSize: 18))
              ),
              
              const SizedBox(width: 6,),
              
              TextButton.icon(onPressed: () {
                Navigator.pushNamed(context, '/events');
              }, 
              icon: const Icon(Icons.event_outlined, color: Colors.black, size: 20),
              label: const Text('Events', style: TextStyle(color: Colors.black, fontSize: 18))),
              
              const SizedBox(width: 6),

              TextButton.icon(onPressed: () {
                Navigator.pushNamed(context, '/ministries');
              },
              icon: const Icon(Icons.groups_outlined, color: Colors.black, size: 20,), 
              label: const Text('Ministries', style: TextStyle(color: Colors.black, fontSize: 18))),
              
              const SizedBox(width: 6),
                
              TextButton.icon(onPressed: () {
                Navigator.pushNamed(context, '/profile');
              },
              icon: const Icon(Icons.person_outlined, color: Colors.black, size: 20), 
              label: const Text('About Us', style: TextStyle(color: Colors.black, fontSize: 18)))   
            ],
          )
          )
        ]
        
      ),

      body: SingleChildScrollView(
        child: Padding(padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Gallery',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const Text('Moments and Activites in the Church', style: TextStyle(fontSize: 16, color: Colors.black54)),
            
              const SizedBox(height: 24,),

              Row(
                children: [
                  Expanded(child: buildGalleryCard(context, 'assets/images/gallery_image1.png', 'Christmas Party')),
                  const SizedBox(width: 16,),
                  Expanded(child: buildGalleryCard(context, 'assets/images/gallery_image2.png', 'Year End Fellow (Praise and Worship)'))
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(child: buildGalleryCard(context, 'assets/images/gallery_image3.png', 'Gabi ng Samahan')),
                  const SizedBox(width: 16,),
                  Expanded(child: buildGalleryCard(context, 'assets/images/gallery_image4.png', 'I am Victorious Conference'))
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(child: buildGalleryCard(context, 'assets/images/gallery_image5.png', 'Thanksgiving Night')),
                  const SizedBox(width: 16,),
                  Expanded(child: buildGalleryCard(context, 'assets/images/gallery_image6.png', 'One Pagsamba @Canlalay, Binan Laguna'))
                ],
              )
            ],



          ),
        ),
      ),
    );

  }  

  Widget buildGalleryCard(BuildContext context, String imagePath, String title){
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(title)),
        );
      },
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16), 
        ),
        clipBehavior: Clip.antiAlias,
        child: SizedBox(
          height: 220,
          child: Stack(
            children: [
              Positioned.fill(child: Image.asset(imagePath, fit: BoxFit.cover)),
              Positioned(bottom: 0, left: 0, right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  color: Colors.black54,
                  child: Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),),
                ),  
              )
            ],
          ),
        ),
      ),
    );
  }
}
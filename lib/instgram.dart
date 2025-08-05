import 'package:flutter/material.dart';
import 'package:myapp/instgram_story_widget.dart';

class Instgram extends StatefulWidget {
  const Instgram({super.key});

  @override
  State<Instgram> createState() => _InstgramState();
}

class _InstgramState extends State<Instgram> {
  bool like = false;

  final List<Map<String, dynamic>> stories = [
    {
      'name': 'Your Story',
      'image': 'assets/jpg/a68f6190-837a-42de-a3d8-e4ad2f3b438a.jpeg',
      'isLive': false,
    },
    {
      'name': 'Einstein',
      'image':
          'assets/jpg/Albert-Einstein-famous-people-of-all-time-1024x942.jpg',
      'isLive': true,
    },
    {
      'name': 'Cristiano',
      'image': 'assets/jpg/who-is-the-most-famous-0.jpg',
      'isLive': false,
    },
    {
      'name': 'Newton',
      'image': 'assets/jpg/isaac-newton-20.webp',
      'isLive': false,
    },
    {
      'name': 'Messi',
      'image': 'assets/jpg/lionel-messi-3.jpg',
      'isLive': false,
    },
    {
      'name': 'Endrick',
      'image':
          'assets/jpg/famous-and-influential-people-who-have-autism-spectrum-disorder-armani-williams.jpg',
      'isLive': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.camera_alt_outlined),
        ),
        title: Text("Instgram"),
        centerTitle: true,
        actions: [
          Stack(
            children: [
              IconButton(onPressed: () {}, icon: Icon(Icons.message_outlined)),
              Positioned(
                right: 10,
                child: CircleAvatar(radius: 5, backgroundColor: Colors.red),
              ),
            ],
          ),
          IconButton(onPressed: () {}, icon: Icon(Icons.send)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 90,
              child: ListView.builder(
                itemCount: stories.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final story = stories[index];
                  return InstgramStoryWidget(
                    name: story['name'],
                    image: story['image'],
                    isLive: story['isLive'],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundImage: AssetImage(
                      'assets/jpg/Dwayne-Johnson.jpg',
                    ),
                  ),
                  SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Dwayne_I",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.verified,
                            color: Colors.blueAccent,
                            size: 14,
                          ),
                        ],
                      ),
                      Text("Tokyo, Japan", style: TextStyle(fontSize: 10)),
                    ],
                  ),
                  Spacer(),
                  IconButton(onPressed: () {}, icon: Icon(Icons.more_horiz)),
                ],
              ),
            ),
            GestureDetector(
              onDoubleTap: () {
                setState(() {
                  like = !like;
                });
              },
              child: Image.asset(
                'assets/jpg/18532.jpg',
                width: MediaQuery.sizeOf(context).width,
                height: 350,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 4),
            Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    like ? Icons.favorite : Icons.favorite_outline,
                    color: like ? Colors.red : Colors.black,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.message_outlined),
                ),
                IconButton(onPressed: () {}, icon: Icon(Icons.send)),
                Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.bookmark_outline),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 8,
                    backgroundImage: AssetImage(
                      "assets/jpg/famous-and-influential-people-who-have-autism-spectrum-disorder-armani-williams.jpg",
                    ),
                  ),
                  SizedBox(width: 4),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(color: Colors.black),
                      children: [
                        TextSpan(text: 'Liked by '),
                        TextSpan(
                          text: 'caring_love',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: ' and '),
                        TextSpan(
                          text: '44,686',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: ' '),
                        TextSpan(
                          text: 'others',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: RichText(
                text: TextSpan(
                  style: TextStyle(color: Colors.black),
                  children: [
                    TextSpan(
                      text: 'Dwayne_l ',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text:
                          'The game in Japan was amazing and I want to share some photos.',
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 4),
            Container(
              padding: EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(onPressed: () {}, icon: Icon(Icons.home)),
                  IconButton(onPressed: () {}, icon: Icon(Icons.search)),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.add_box_outlined),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.favorite_outline),
                  ),
                  CircleAvatar(
                    radius: 12,
                    backgroundImage: AssetImage(
                      'assets/jpg/Dwayne-Johnson.jpg',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

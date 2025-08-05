import 'package:flutter/material.dart';

class InstgramStoryWidget extends StatelessWidget {
  const InstgramStoryWidget({
    super.key,
    required this.name,
    required this.image,
    this.isLive = false,
  });

  @override
  final String name;
  final String image;
  final bool? isLive;
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 65,
                height: 65,
                padding: EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      Color(0xffFBAA47),
                      Color(0xffD91A46),
                      Color(0xffA60F93),
                    ],
                  ),
                ),
                child: Container(
                  width: 65,
                  height: 65,
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: CircleAvatar(backgroundImage: AssetImage(image)),
                ),
              ),
              if (isLive != null)
                if (isLive!)
                  Positioned(
                    bottom: 0,
                    left: 10,
                    child: Container(
                      width: 50,
                      height: 30,
                      padding: EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                      ),
                      child: Container(
                        width: 50,
                        height: 30,

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          gradient: LinearGradient(
                            colors: [Color(0xffD91A46), Color(0xffA60F93)],
                          ),
                        ),
                        child: Center(
                          child: Text(
                            "Live",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
            ],
          ),
          SizedBox(height: 4),
          Text(name, style: TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

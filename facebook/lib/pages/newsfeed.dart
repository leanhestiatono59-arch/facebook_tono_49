import 'package:facebook/model/story_model.dart';
import 'package:facebook/widgets/createpost.dart';
import 'package:facebook/widgets/newsfeed.post.dart';
import 'package:facebook/widgets/storieslist.dart';
import 'package:flutter/material.dart';

class Newsfeed extends StatefulWidget {
  const Newsfeed({super.key});

  @override
  State<Newsfeed> createState() => _NewsfeedState();
}

class _NewsfeedState extends State<Newsfeed> {
List<StoryModel>stories = [
  StoryModel(id: '1', username: 'juan',
   profileImagePath: 'assets/profile/prof1.jpg', 
   storyImagePath: 'assets/myday/myday1.jpg',
    timestamp: DateTime.now().subtract(const Duration(hours: 5)),
     isViewed: false),

     StoryModel(id: '2', username: 'steve',
   profileImagePath: 'assets/profile/prof2.jpg', 
   storyImagePath: 'assets/myday/myday2.jpg',
    timestamp: DateTime.now().subtract(const Duration(hours: 5)),
     isViewed: false),

     StoryModel(id: '3', username: 'juan3',
   profileImagePath: 'assets/profile/prof3.jpg', 
   storyImagePath: 'assets/myday/myday3.jpg',
    timestamp: DateTime.now().subtract(const Duration(hours: 5)),
     isViewed: false),

     StoryModel(id: '4', username: 'juan4',
   profileImagePath: 'assets/profile/prof4.jpg', 
   storyImagePath: 'assets/myday/myday4.jpg',
    timestamp: DateTime.now().subtract(const Duration(hours: 5)),
     isViewed: false),

     StoryModel(id: '5', username: 'juan5',
   profileImagePath: 'assets/profile/prof5.jpg', 
   storyImagePath: 'assets/myday/myday5.jpg',
    timestamp: DateTime.now().subtract(const Duration(hours: 5)),
     isViewed: false),

];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Image.asset("assets/icon/logo.png",
        height: 80,
        ),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search)),
          DrawerButton(),
        ],
      ),
      body:SingleChildScrollView(
        child: Column(
          children: [Createpost(),
          StoriesList(
          stories: stories,
          onStoryTap: (story) {},
          ),
          NewsFeedPost(),
          NewsFeedPost(
            name: "juan",
            caption: "Having a great day!",
            imageurl: "assets/myday/myday2.jpg"),
          
          NewsFeedPost(
            name: "Ann",
            caption: "Stories",
            imageurl: "assets/myday/myday4.jpg"),
          ],
        ),
      ),
    );
  }
}
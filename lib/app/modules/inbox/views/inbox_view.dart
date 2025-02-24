import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';

import '../../../routes/app_pages.dart';
import '../controllers/inbox_controller.dart';

class InboxView extends GetView<ChatController> {
  const InboxView({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Inbox", style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 40),
        const ChatItem(
            profilepic:
                "https://pics.craiyon.com/2023-07-15/dc2ec5a571974417a5551420a4fb0587.webp",
            name: "Md Shihab Uddin",
            location: "Baghaichhari > Rangamati",
            time: "14 min ago"),
        const ChatItem(
            profilepic: "https://pbs.twimg.com/media/FjU2lkcWYAgNG6d.jpg",
            name: "Ahmed Ali",
            location: "Baghaichhari > Rangamati",
            time: "14 min ago"),
        const ChatItem(
            profilepic:
                "https://designimages.appypie.com/profilepicture/profilepicture-10-portrait-photography.jpg",
            name: "Mojibur Rahman",
            location: "Baghaichhari > Rangamati",
            time: "14 min ago"),
      ],
    ).paddingAll(16);
  }
}

class ChatItem extends StatelessWidget {
  const ChatItem(
      {super.key,
      required this.profilepic,
      required this.name,
      required this.location,
      required this.time});

  final String profilepic;
  final String name;
  final String location;
  final String time;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(Routes.CHAT);
      },
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(
                profilepic,
              ),
              radius: 25,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      color: secondaryColor,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    location,
                    style: const TextStyle(
                      color: greyColor,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    time,
                    style: const TextStyle(
                      color: greyColor,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: greyColor,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

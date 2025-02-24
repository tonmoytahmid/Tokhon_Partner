import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:ridedriver/app/Theme/colors.dart';
import 'package:ridedriver/app/widgets/custom_text_field.dart';

import '../controllers/chat_controller.dart';

class ChatView extends GetView<ChatController> {
  const ChatView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(Icons.close))
                  .paddingOnly(
                right: 10,
              ),
              const CircleAvatar(
                  backgroundImage: NetworkImage(
                      'https://pbs.twimg.com/media/FjU2lkcWYAgNG6d.jpg')),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'John Doe',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'Active now',
                    style: TextStyle(
                      color: greyColor,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          const ReceiveMessageBubble(message: "Hello"),
          const SendMessageBubble(message: "How are you?", time: "10:00 AM"),
          const ReceiveMessageBubble(message: "I am fine"),
          const SizedBox(
            height: 30,
          ),
          CustomTextField(
            text: "Type a message...",
            suffixIcon: IconButton(
                onPressed: () {},
                icon: SvgPicture.asset("assets/icon/send_msg.svg")),
          ),
        ],
      ).paddingSymmetric(horizontal: 16, vertical: 10),
    ));
  }
}

class SendMessageBubble extends StatelessWidget {
  final String message;
  final String time;

  const SendMessageBubble(
      {super.key, required this.message, required this.time});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
            padding: const EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Text(
              message,
              style: const TextStyle(color: whiteColor, fontSize: 16.0),
            ),
          ),
          const SizedBox(height: 4.0),
          Text(
            'Seen - $time',
            style: const TextStyle(color: greyColor, fontSize: 12.0),
          ).paddingOnly(right: 8.0),
        ],
      ),
    );
  }
}

class ReceiveMessageBubble extends StatelessWidget {
  final String message;

  const ReceiveMessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Text(
          message,
          style: const TextStyle(color: Colors.black, fontSize: 16.0),
        ),
      ),
    );
  }
}

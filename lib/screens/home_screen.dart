import 'package:flutter/material.dart';
import 'package:zoom_clone/auth/auth_methods.dart';
import 'package:zoom_clone/screens/history_meeting_screen.dart';
import 'package:zoom_clone/utils/colors.dart';
import 'package:zoom_clone/widgets/custom_button.dart';
import 'package:zoom_clone/widgets/home_meeting_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int _page = 0;

  onPageChanged(int page) {
    setState(() {
      _page = page;
    });
  }
List<Widget> pages=[
const MeetingScreen(),
  const HistoryMeetingScreen(),
  const Text('Contacts'),
  CustomButton(text: 'Log Out', onPressed: ()=>
  AuthMethods().signOut()
  ),
];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: Text("Meet & Chat"),
        centerTitle: true,
      ),
      body: pages[_page],
      bottomNavigationBar: BottomNavigationBar(
        unselectedItemColor: Colors.grey,
        selectedItemColor: Colors.white,
        onTap: onPageChanged,
        currentIndex: _page,
        type: BottomNavigationBarType.fixed,
        unselectedFontSize: 14,
        items: const [
          BottomNavigationBarItem(
            backgroundColor: Colors.white24,
            // backgroundColor: footerColor,
            icon: Icon(Icons.comment_bank),
            label: 'Meet & Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lock_clock),
            label: 'Meetings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent_outlined),
            label: 'Contacts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.comment_bank),
            label: 'Settings',
          ),
        ],
      ),

    );
  }
}

class MeetingScreen extends StatelessWidget {
  const MeetingScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(

        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              HomeMeetingButton(onPressed: (){

              }, icon: Icons.videocam, text: 'New Meeting',),
              HomeMeetingButton(onPressed: (){

              }, icon: Icons.add_box_rounded, text: 'Join Meeting',),
              HomeMeetingButton(onPressed: (){

              }, icon: Icons.calendar_today, text: 'Schedule',),HomeMeetingButton(onPressed: (){

              }, icon: Icons.arrow_upward_outlined, text: 'Share Screen',)
            ],
          ),
          Expanded(child: Center(child: Text('Create/Join Meetings with just a click!',style: TextStyle(
              fontWeight: FontWeight.bold
          ),),))

        ]);
  }
}

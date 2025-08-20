// import 'package:flutter/material.dart';
// import 'package:movies_app/features/home/persentation/views/chat_bot_view.dart';
// import 'package:movies_app/features/home/persentation/views/movie_view.dart';


// class CustomBottomNavigationBar extends StatefulWidget {
//   const CustomBottomNavigationBar({super.key});

//   @override
//   State<CustomBottomNavigationBar> createState() => _MyWidgetState();
// }

// class _MyWidgetState extends State<CustomBottomNavigationBar> {
//   List screens = [
    
//     Center(child: Text("Screen277")),
//      Center(child: Text("Screen2")),
//    ChatBotView(),
//     MovieView(),
//   ];
//   int currentIndex = 0;
//   PageController controller = PageController();
//   void nextPage(index) {
//     setState(() {
//       currentIndex = index;
//       controller.jumpToPage(index);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color.fromARGB(255, 31, 31, 48).withOpacity(0.3),
//       bottomNavigationBar: Container(
//         padding: EdgeInsets.all(17),
//         margin: EdgeInsets.symmetric(horizontal:40 ),
//         decoration: BoxDecoration(
//       color: Color.fromRGBO(157, 157, 225, 1).withOpacity(0.3),
//       borderRadius: BorderRadius.all(Radius.circular(24)),
      
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             IconButton(onPressed: (){
//                nextPage(4);
//             }, icon:Image.asset("assets/icons/home_icon.png",height: 30,width: 30,)),
//               IconButton(onPressed: (){
//                    nextPage(0);
//               }, icon:Image.asset("assets/icons/home_icon.png",height: 30,width: 30)),
//               IconButton(onPressed: (){
//                    nextPage(1);
//               }, icon:Image.asset("assets/icons/home_icon.png",height: 30,width: 30)),
//               IconButton(onPressed: (){
//                    nextPage(2);
//               }, icon:Image.asset("assets/icons/home_icon.png",height: 30,width: 30)),

              
          
//           ],
//         ),
//       ),

//       // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
//       // floatingActionButton: Container(
//       //   width: 70,
//       //   height: 70,
//       //   decoration: BoxDecoration(
//       //     shape: BoxShape.circle,
//       //     gradient: LinearGradient(
//       //       colors: [Color(0xFFFF35B8), Color(0xFF09FACA)],
//       //       begin: Alignment.topLeft,
//       //       end: Alignment.bottomRight,
//       //     ),
//       //   ),
//       //   child: IconButton(
//       //     icon: Icon(Icons.home_filled, color: Colors.white,size: 40,),
//       //     onPressed: () {
//       //       nextPage(4);
//       //     },
//       //   ),
//       // ),
//       // bottomNavigationBar: BottomAppBar(
//       //   color: Colors.transparent,
//       //   shape: CircularNotchedRectangle(),
//       //   notchMargin: 3,
//       //   child: Row(
//       //     children: [
//       //       Expanded(
//       //         child: IconButton(
//       //           onPressed: () {
//       //             nextPage(0);
//       //           },
//       //           icon: Icon(Icons.search, color: Colors.white,size: 35,),
//       //         ),
//       //       ),
//       //       Expanded(
//       //         child: IconButton(
//       //           onPressed: () {
//       //             nextPage(1);
//       //           },
//       //           icon: Icon(Icons.play_lesson_outlined, color: Colors.white,size: 35,),
//       //         ),
//       //       ),
//       //       Expanded(
//       //         child: IconButton(
//       //           onPressed: () {
//       //             nextPage(2);
//       //           },
//       //           icon: Icon(Icons.chat, color: Colors.white,size: 35,),
//       //         ),
//       //       ),
           
//       //     ],
//       //   ),
//       // ),
//       body: PageView.builder(
//         controller: controller,
//         itemCount: screens.length,
//         itemBuilder: (context, index) {
//           return screens[index];
//         },
//       ),
//     );
//   }
// }

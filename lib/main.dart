import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'services/hive_service.dart';
import 'Pages/GetStarted.dart';

//0xFF1C2B28 -


//0xFFF6F8F7- მოთეთრო მწვანე
//0xff739086 - ღია მწვანე
//0xFF24524A - მუქი მწვანე

//859e95 - ღია მწვანე
//0xFFE6EAE7 - ძალიან ღია მწვანე


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await HiveService.openDailyBox();

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: ThreeGoodThingsScreen(),
      home: const GetStarted(),
    );
  }
}
    // home: const GetStarted(),
//       home: Scaffold(
//         backgroundColor: const Color(0xFFF6F7FB),
//         appBar: AppBar(
//           elevation: 0,
//           backgroundColor: const Color(0xFF213448),
//           centerTitle: true,
//           title: const Text(
//             '3 Good Things',
//             style: TextStyle(
//               color: Color(0xFFE7F2EF),
//               fontFamily: 'Poppins',
//               fontWeight: FontWeight.w400,
//               fontSize: 24,
//             ),
//           ),
//         ),
//         body: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 15),
//           child: Column(
//             children: [
//               // Top border line
//               Container(
//                 height: 1,
//                 color: Colors.grey.shade300,
//               ),
//               const SizedBox(height: 16),
//
//               // Row of inputs
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: const [
//                   GoodThingInput(number: '1'),
//                   GoodThingInput(number: '2'),
//                   GoodThingInput(number: '3'),
//                 ],
//               ),
//
//               const SizedBox(height: 16),
//               // Bottom border line
//               Container(
//                 height: 1,
//                 color: Colors.grey.shade300,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class GoodThingInput extends StatelessWidget {
//   final String number;
//
//   const GoodThingInput({super.key, required this.number});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 110,
//       height: 100, // taller to allow multi-line input
//       padding: const EdgeInsets.all(7),
//       decoration: BoxDecoration(
//         color: const Color(0xFF94B4C1), // hardcoded single color for all containers
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade400),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 4,
//             offset: Offset(2, 2),
//           ),
//         ],
//       ),
//       child: Scrollbar(
//         // Optional scrollbar for vertical scrolling inside each card
//         thumbVisibility: true,
//         child: TextField(
//           maxLines: null,
//           textAlign: TextAlign.center,
//           keyboardType: TextInputType.multiline,
//           style: const TextStyle(
//             fontFamily: 'PlayFairDisplay',
//             fontSize: 14,
//             color: Color(0xFF213448),
//             fontWeight: FontWeight.w400,
//           ),
//           decoration: InputDecoration(
//             hintText: number,
//             hintStyle: TextStyle(
//               fontFamily: 'Poppins',
//               fontSize: 16,
//               fontWeight: FontWeight.w200,
//               color: Colors.grey.shade100,
//             ),
//             border: InputBorder.none,
//           ),
//         ),
//       ),
//     );
//   }
// }

//
// class ThreeGoodThingsScreen extends StatelessWidget {
//   const ThreeGoodThingsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F8F7),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF24524A),
//         elevation: 0,
//         centerTitle: true,
//         title: const Text(
//           '3 Good Things',
//           style: TextStyle(
//             fontFamily: 'Poppins',
//             color: Color(0xFFF6F8F7),
//           ),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: const [
//             Text(
//               'What made today good?',
//               style: TextStyle(
//                 fontFamily: 'Delius',
//                 fontSize: 18,
//                 fontWeight: FontWeight.w600,
//                 color: Color(0xFF24524A),
//               ),
//               textAlign: TextAlign.center,
//             ),
//
//             SizedBox(height: 20),
//
//             GoodThingInput(hint: '1'),
//             SizedBox(height: 12),
//             GoodThingInput(hint: '2'),
//             SizedBox(height: 12),
//             GoodThingInput(hint: '3'),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
// class GoodThingInput extends StatelessWidget {
//   final String hint;
//
//   const GoodThingInput({super.key, required this.hint});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//       decoration: BoxDecoration(
//         color: const Color(0xFFE6EAE7),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: TextField(
//         maxLines: 2,
//         decoration: InputDecoration(
//           hintText: hint,
//           hintStyle: TextStyle(
//             fontFamily: 'Poppins',
//             color: Colors.grey.shade700,
//           ),
//           border: InputBorder.none,
//         ),
//         style: const TextStyle(
//           fontFamily: 'Poppins',
//           color: Color(0xFF24524A),
//         ),
//       ),
//     );
//   }
// }

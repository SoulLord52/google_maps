import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps/src/core/cubit/HomeCubit.dart';
import 'package:google_maps/src/features/screens/HomeScreen.dart';
import 'package:toastification/toastification.dart';

void main() {
  runApp(MultiBlocProvider(
      providers: [BlocProvider(create: (context) => HomeCubit())],
      child: MinimalMapApp()));
}

class MinimalMapApp extends StatelessWidget {
   MinimalMapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.light(primary: CupertinoColors.systemCyan),
          scaffoldBackgroundColor:
           Color(0xFFF2F2F7),
          useMaterial3: true,
          fontFamily: '.SF Pro Text',
        ),
        home: HomeScreen(),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_state_synchronization_example/providers/themeChange.dart';
import 'package:simple_state_synchronization_example/theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<changeThemeModel> (
        builder: (context, themeModel, child) {
          return Container(
            color: themeModel.isDark ? AppColors.black : AppColors.white,
            child: Center(
              child: ElevatedButton(
                child: Text("Change theme"),
                onPressed: (){
                  Provider.of<changeThemeModel>(context, listen: false).changeTheme();
                },
              ),
            ),
          );
        }
      );
  }
}

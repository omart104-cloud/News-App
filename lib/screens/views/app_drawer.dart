import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_c17_st/core/theme/bloc/cubit.dart';
import 'package:news_c17_st/core/theme/light_theme.dart';

class AppDrawer extends StatelessWidget {
  Function onDrawerClicked;

  AppDrawer({super.key, required this.onDrawerClicked});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width * .8,

      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 200,
              child: Center(
                child: Text(
                  "News App",
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Expanded(
              child: Container(
                color: Colors.black,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    GestureDetector(
                      onTap: () {
                        onDrawerClicked();
                      },
                      child: Container(
                        color: Colors.black,
                        padding: EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Image.asset("assets/images/home.png"),
                            SizedBox(width: 12),
                            Text(
                              "Go To Home",
                              style: GoogleFonts.inter(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Divider(thickness: 2,),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset("assets/images/theme.png"),
                              SizedBox(width: 12,),
                              Text(
                                "Theme",
                                style: GoogleFonts.inter(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.white,
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: DropdownButton<String>(
                              value:
                                  ThemeCubit.get(context).baseColors
                                      is LightTheme
                                  ? 'light'
                                  : 'dark',
                              isExpanded: true,
                              dropdownColor: Colors.grey.shade900,
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                              underline: SizedBox(),
                              padding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              items: [
                                DropdownMenuItem(
                                  value: 'light',
                                  child: Text('Light '),
                                ),
                                DropdownMenuItem(
                                  value: 'dark',
                                  child: Text('Dark '),
                                ),
                              ],
                              onChanged: (value) {
                                if (value != null) {
                                  ThemeCubit.get(context).changeTheme();
                                  Navigator.pop(context);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

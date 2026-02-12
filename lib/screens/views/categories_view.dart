import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_c17_st/core/theme/bloc/cubit.dart';
import 'package:news_c17_st/models/category_model.dart';

class CategoriesView extends StatelessWidget {
  Function onCategoryClicked;

  CategoriesView({super.key, required this.onCategoryClicked});

  var categories = CategoryModel.getCategoriesList();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ThemeCubit.get(context).baseColors.background,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Good Morning\nHere is Some News For You",
                style: GoogleFonts.inter(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 18),
              ListView.separated(
                separatorBuilder: (context, index) => SizedBox(height: 18),
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      onCategoryClicked(categories[index]);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade900,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Stack(
                        alignment: index.isOdd
                            ? Alignment.bottomLeft
                            : Alignment.bottomRight,
                        children: [
                          Align(
                            alignment: index.isEven ? Alignment.centerLeft : Alignment.centerRight,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Image.asset(categories[index].image,height: 220,width: MediaQuery.of(context).size.width * 0.50,fit: BoxFit.cover,),
                            ),
                          ),
                        Container(
                          padding: EdgeInsets.only(
                            left: index.isOdd ? 0 : 20,
                            right: index.isEven ? 0 : 20,
                          ),

                          margin: EdgeInsets.only(
                            bottom: 20,
                            left: index.isOdd ? 16 : 0,
                            right: index.isEven ? 16 : 0,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Visibility(
                                visible: index.isOdd,
                                child: Image.asset(
                                  "assets/images/arrow_back.png",
                                ),
                              ),
                              Text(
                                "View All",
                                style: GoogleFonts.inter(
                                  fontSize: 25,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Visibility(
                                visible: index.isEven,
                                child: Image.asset("assets/images/arrow.png"),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: 130,
                          left: index.isOdd ? 15 : null,
                          right: index.isOdd ? null : 15,

                          child: Text(
                            categories[index].label,
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    )
                    );
                  },
                itemCount: categories.length,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

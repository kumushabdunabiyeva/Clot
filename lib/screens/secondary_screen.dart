import 'package:clot_exam/colors/clot_colors.dart';
import 'package:clot_exam/model/clot_model.dart';
import 'package:clot_exam/provider/clot_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SecondaryScreen extends StatelessWidget {
  const SecondaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: FutureBuilder(
        future: context.read<ClotProvider>().getClotNews(),
        builder: (context, snap) {
          if (snap.hasData) {
            if (snap.data.runtimeType == ClotModel) {
              final data = snap.data as ClotModel;
              return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [SizedBox(height: 25,),
              CircleAvatar(
                radius: 25,
                backgroundColor: Colors.grey.withAlpha(50),
                child: Center(child: SvgPicture.asset('assets/icons/left2.svg')),
              ),
              SizedBox(height: 20),
              Text(
                'Hoddies (240)',
                style: GoogleFonts.poppins(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              SizedBox(height: 20),
              SizedBox(height: 650,width: double.infinity,
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,mainAxisSpacing: 20,crossAxisSpacing: 20,mainAxisExtent: 300
                  ),
                  itemBuilder: (context, index) {
                    return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: Colors.grey.withAlpha(50),
                        ),
                        height:250 ,
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                           ClipRRect(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(8),
                                        topRight: Radius.circular(8),
                                      ),
                                      child: Stack(
                                        children: [
                                          Image.network(
                                            data
                                                .data
                                                .products[index]
                                                .additionalImageUrls
                                                .first,
                                            headers: {
                                              'x-rapidapi-key':
                                                  "e52874bb85msh3a2f7142935a93ap184c5djsneb4b184ab3aa",
                                            },
                                            height: 220,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                                  return Image.network(
                                                    'https://plus.unsplash.com/premium_photo-1676236306466-25ba882070b3?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=688',
                                                    height: 220,
                                                    width: double.infinity,fit: BoxFit.cover,
                                                  
                                                  );
                                                },
                                           
                                          ),
                                          Positioned(
                                            right: 10,
                                            child: CircleAvatar(
                                              backgroundColor: AppColors.grey.withAlpha(200),
                                              child: SvgPicture.asset(
                                                'assets/icons/like.svg',
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 4,
                                        vertical: 8,
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: 20,
                                            child: Text(
                                              data.data.products[index].name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          SizedBox(height: 8,),
                                          Text(
                                            data
                                                .data
                                                .products[index]
                                                .price
                                                .lowestPriceInLast30Days
                                                .text,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                          ],
                        ),
                      );
                  },
                ),
              ),
            ],
          ),
        ),
              );
               } else {
              return Center(child: Text('error'));
            }
          }else if (snap.connectionState == ConnectionState.waiting)
          {return Center(child: CircularProgressIndicator(),);} else {
            return SizedBox();
          }
        },
      ),
    );
  }
}

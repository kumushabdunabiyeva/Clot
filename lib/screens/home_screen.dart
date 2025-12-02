import 'package:clot_exam/colors/clot_colors.dart';
import 'package:clot_exam/model/clot_model.dart';
import 'package:clot_exam/provider/clot_provider.dart';
import 'package:clot_exam/screens/secondary_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    int currentIndex = 0;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        centerTitle: true,
        title: Container(
          height: 40,
          width: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.grey.withAlpha(50),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Men',
                style: GoogleFonts.gabarito(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 2),
              SvgPicture.asset('assets/icons/down.svg'),
            ],
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              radius: 30,
              backgroundColor: AppColors.purple,
              child: SvgPicture.asset('assets/icons/bag.svg'),
            ),
          ),
        ],
        leading: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: CircleAvatar(
            backgroundColor: Colors.grey,
            radius: 40,
            child: Image.asset('assets/images/profile.png', fit: BoxFit.cover),
          ),
        ),
      ),
      body: FutureBuilder(
        future: context.read<ClotProvider>().getClotNews(),
        builder: (context, snap) {
          if (snap.hasData) {
            if (snap.data.runtimeType == ClotModel) {
              final data = snap.data as ClotModel;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      TextField(
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide(color: AppColors.white),
                          ),
                          fillColor: Colors.grey.withAlpha(50),
                          filled: true,
                          prefixIcon: Padding(
                            padding: const EdgeInsets.all(11.0),
                            child: SvgPicture.asset('assets/icons/search2.svg'),
                          ),
                          hintText: 'Search',
                          hintStyle: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Text(
                            'Categories',
                            style: GoogleFonts.gabarito(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Spacer(),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => SecondaryScreen(),
                                ),
                              );
                            },
                            child: Text(
                              'See All',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      SizedBox(
                        height: 150,
                        width: double.infinity,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,

                          shrinkWrap: true,

                          itemCount: data.data.products.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: CircleAvatar(
                                    radius: 40,
                                    backgroundColor: Colors.grey.withAlpha(50),
                                    child: Image.network(
                                      data.data.products[index].imageUrl,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) =>
                                              Center(child: Text('No image')),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(data.data.products[index].brandName),
                              ],
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Text(
                            'Top Selling',
                            style: GoogleFonts.gabarito(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Spacer(),
                          Text(
                            'See All',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      SizedBox(
                        height: 320,
                        width: double.infinity,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,

                          shrinkWrap: true,

                          itemCount: data.data.products.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: AppColors.grey,
                                ),
                                height: 300,
                                width: 180,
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
                                                    width: double.infinity,
                                                    fit: BoxFit.cover,
                                                  );
                                                },
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                          Positioned(
                                            right: 10,
                                            child: CircleAvatar(
                                              backgroundColor: AppColors.grey
                                                  .withAlpha(200),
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
                                        horizontal: 10,
                                        vertical: 8,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: 15,
                                            child: Text(
                                              data.data.products[index].name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          SizedBox(height: 8),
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
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Text(
                            'News In',
                            style: GoogleFonts.gabarito(
                              fontSize: 16,
                              color: AppColors.purple,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Spacer(),
                          Text(
                            'See All',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      SizedBox(
                        height: 320,
                        width: double.infinity,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,

                          shrinkWrap: true,

                          itemCount: data.data.products.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: AppColors.grey,
                                ),
                                height: 300,
                                width: 180,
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
                                                  "a03e02baf1msh84599e871cd4e43p167b3cjsn3341ef4dac04",
                                            },
                                            height: 220,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                                  return Image.network(
                                                    'https://plus.unsplash.com/premium_photo-1676236306466-25ba882070b3?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=688',
                                                    height: 220,
                                                    width: double.infinity,
                                                    fit: BoxFit.cover,
                                                  );
                                                },
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                          Positioned(
                                            right: 10,
                                            child: CircleAvatar(
                                              backgroundColor: AppColors.grey
                                                  .withAlpha(200),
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: 20,
                                            child: Text(
                                              data.data.products[index].name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          SizedBox(height: 8),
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
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: AppColors.purple,
        onTap: (index) {
          print('Index $index');
          currentIndex = index;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/uy.svg',
              colorFilter: ColorFilter.mode(
                currentIndex == 0 ? AppColors.purple : Colors.grey,
                BlendMode.srcIn,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/bell2.svg',
              colorFilter: ColorFilter.mode(
                currentIndex == 1 ? AppColors.purple : Colors.grey,
                BlendMode.srcIn,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/saved2.svg',
              colorFilter: ColorFilter.mode(
                currentIndex == 2 ? AppColors.purple : Colors.grey,
                BlendMode.srcIn,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              'assets/icons/person2.svg',
              colorFilter: ColorFilter.mode(
                currentIndex == 3 ? AppColors.purple : Colors.grey,
                BlendMode.srcIn,
              ),
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}

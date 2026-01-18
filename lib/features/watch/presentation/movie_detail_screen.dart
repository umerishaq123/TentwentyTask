import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tentwentytask/core/constants/colors.dart';
import 'package:tentwentytask/core/constants/format_date.dart';
import 'package:tentwentytask/core/widgets/custom_button_widget.dart';
import 'package:tentwentytask/features/watch/data/models/upcomming_movies_response_model.dart';
import 'package:tentwentytask/routes/routes_name.dart';

class MovieDetailScreen extends StatefulWidget {
  final Movie moviesData;
  const MovieDetailScreen({super.key, required this.moviesData});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  final List<int> containerIds = [1, 2, 3, 4];
  @override
  Widget build(BuildContext context) {
    final String date = formatDate(widget.moviesData.releaseDate.toString());
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: height * 0.55,
                  width: double.infinity,
                  child: Image.network(
                    widget.moviesData.posterPath != null
                        ? 'https://image.tmdb.org/t/p/w500${widget.moviesData.posterPath}'
                        : 'https://via.placeholder.com/500x300',
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 30,
                  left: 20,
                  child: Row(
                    children: [
                      InkWell(
                        onTap: () {
                          context.pop();
                        },
                        child: Icon(
                          Icons.arrow_back_ios,
                          color: AppColors.whiteColor,
                        ),
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Watch",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 40,
                  left: 50,
                  right: 50,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "In Theater $date",
                        style: GoogleFonts.poppins(
                          color: AppColors.whiteColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: height * 0.02),
                      CustomButtonWidget(
                        color: AppColors.secondaryColor,
                        width: double.infinity,
                        height: height * 0.07,
                        onTap: () {
                          context.push(RoutesName.getTicketScreen);
                        },
                        title: "Get Tickets",
                      ),
                      SizedBox(height: height * 0.02),
                      CustomButtonWidget(
                        // color: ,
                        width: double.infinity,
                        height: height * 0.07,
                        prefixIcon: Icons.play_arrow,
                        onTap: () {},
                        title: "Watch Trailer",
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Genres",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 30,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: containerIds.length,
                      itemBuilder: (context, index) {
                        final id = containerIds[index];
                        final containerData = getContainerData(id);
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Container(
                            width: 60,
                            height: height * 0.001,
                            decoration: BoxDecoration(
                              color: containerData['color'],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(
                              child: Text(
                                containerData['text'],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    "Overview",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    widget.moviesData.overview ?? "",
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: AppColors.greyColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> getContainerData(int id) {
    switch (id) {
      case 1:
        return {'color': AppColors.secondaryColor, 'text': 'Action'};
      case 2:
        return {'color': AppColors.pinkColor, 'text': 'Thriller'};
      case 3:
        return {'color': AppColors.darkBlueColor, 'text': 'Science'};

      default:
        return {'color': AppColors.orangeColor, 'text': 'Fiction'};
    }
  }
}

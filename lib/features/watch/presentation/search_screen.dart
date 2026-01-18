import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tentwentytask/core/widgets/custom_search_widget.dart';
import 'package:tentwentytask/features/watch/data/models/upcomming_movies_response_model.dart';
import 'package:tentwentytask/routes/routes_name.dart';

class SearchScreen extends StatefulWidget {
  List<Movie> moviesList;
  SearchScreen({super.key, required this.moviesList});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 40),
              CustomSearchBar(
                controller: _searchController,
                onChanged: (value) {},
                hintText: "TV shows, movies and more",
              ),
              SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true, // <--- important
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.moviesList.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 1,
                  crossAxisSpacing: 15,
                  childAspectRatio: 1.4,
                ),
                itemBuilder: (context, index) {
                  final movie = widget.moviesList[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          // height: height * 0.22,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            image: DecorationImage(
                              image: NetworkImage(
                                movie.posterPath != null
                                    ? 'https://image.tmdb.org/t/p/w500${movie.posterPath}'
                                    : 'https://via.placeholder.com/500x300',
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        InkWell(
                          onTap: () {
                            context.push(
                              RoutesName.movieDetail,
                              extra: {"moviesData": movie},
                            );
                          },
                          child: Container(
                            height: height * 0.22,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Colors.black.withOpacity(0.7),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: 15,
                          left: 15,
                          right: 15,
                          child: Text(
                            movie.title ?? "",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

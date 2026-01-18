import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:tentwentytask/core/constants/colors.dart';
import 'package:tentwentytask/core/constants/images.dart';
import 'package:tentwentytask/core/widgets/custom_button_widget.dart';

class GetTicketScreen extends StatefulWidget {
  const GetTicketScreen({super.key});

  @override
  State<GetTicketScreen> createState() => _GetTicketScreenState();
}

class _GetTicketScreenState extends State<GetTicketScreen> {
  DateTime _selectedDate = DateTime.now();

  final List<Map<String, dynamic>> _theaterData = [
    {
      "image": AppImages.mapimage,
      'time': '12:30',
      'theater': 'Cineplex',
      'screen': 'Screen 1',
      'price': '\$50',
      'bonus': '2500 bonus',
    },
    {
      "image": AppImages.mapimage,
      'time': '14:45',
      'theater': 'PVR Cinemas',
      'screen': 'Screen 3',
      'price': '\$60',
      'bonus': '3000 bonus',
    },
    {
      "image": AppImages.mapimage,
      'time': '18:00',
      'theater': 'IMAX',
      'screen': 'Screen 2',
      'price': '\$75',
      'bonus': '4000 bonus',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final totalDays = getDaysInMonth(now.year, now.month);
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// App bar image
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 10),
              child: Image.asset(AppImages.appbarimage, height: 55),
            ),

            /// Back + title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back_ios),
                  ),
                  const Spacer(),
                  Column(
                    children: [
                      Text(
                        "The King's Man",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "In theaters December 22, 2021",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: AppColors.secondaryColor,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// Date Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: AppColors.secondaryColor.withOpacity(0.15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Date",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    height: 34,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: totalDays,
                      itemBuilder: (_, index) {
                        final date = DateTime(now.year, now.month, index + 1);
                        final isSelected = _selectedDate.day == date.day;

                        return GestureDetector(
                          onTap: () => setState(() => _selectedDate = date),
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: dateItem(date, isSelected),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Theater Cards
                  SizedBox(
                    height: height * 0.42,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _theaterData.length,
                      itemBuilder: (_, index) {
                        final data = _theaterData[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: SizedBox(
                            width: width * 0.8,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${data['time']}  ${data['theater']}",
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),

                                const SizedBox(height: 10),

                                Container(
                                  height: height * 0.28,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: AppColors.secondaryColor,
                                    ),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: Image.asset(
                                      data['image'],
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 10),

                                Row(
                                  children: [
                                    Text(
                                      "From ",
                                      style: GoogleFonts.poppins(
                                        color: AppColors.greyColor,
                                      ),
                                    ),
                                    Text(
                                      data['price'],
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      "or ",
                                      style: GoogleFonts.poppins(
                                        color: AppColors.greyColor,
                                      ),
                                    ),
                                    Text(
                                      data['bonus'],
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 70),

                  /// Button
                  CustomButtonWidget(
                    title: "Select Seat",
                    height: height * 0.065,
                    width: double.infinity,
                    color: AppColors.secondaryColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Date Chip
  Widget dateItem(DateTime date, bool isSelected) {
    return Container(
      width: 60,
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.secondaryColor.withOpacity(0.2)
            : AppColors.lightGreyColor,
        borderRadius: BorderRadius.circular(10),
        border: isSelected ? Border.all(color: AppColors.secondaryColor) : null,
      ),
      child: Center(
        child: Text(
          "${date.day} ${DateFormat('MMM').format(date)}",
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isSelected ? AppColors.secondaryColor : AppColors.greyColor,
          ),
        ),
      ),
    );
  }

  int getDaysInMonth(int year, int month) {
    final nextMonth = month == 12
        ? DateTime(year + 1, 1)
        : DateTime(year, month + 1);
    return nextMonth.subtract(const Duration(days: 1)).day;
  }
}

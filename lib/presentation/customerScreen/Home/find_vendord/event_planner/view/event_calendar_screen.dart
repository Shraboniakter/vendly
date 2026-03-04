import 'package:flutter/material.dart';


import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../../../core/route/route_name.dart';
import '../../../../../widgets/primary_button.dart';

class EventCalendarScreen extends StatefulWidget {
  const EventCalendarScreen({super.key});

  @override
  State<EventCalendarScreen> createState() => _EventCalendarScreenState();
}

class _EventCalendarScreenState extends State<EventCalendarScreen> {
  DateTime _focusedDay = DateTime(2026, 1, 1);
  DateTime? _selectedDay = DateTime(2026, 1, 3);
  String _selectedTime = "10:30 AM";

  final List<String> timeSlots = [
    "09:00 AM",
    "10:30 AM",
    "11:00 AM",
    "12:30 PM",
    "02:00 PM",
    "03:00 PM",
  ];

  final List<String> bookedSlots = ["11:00 AM", "03:00 PM"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,

        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xFFF6F7F9),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: const Text(
          'Select Date',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: Color(0xFFF8F7FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Color(0xFF7B61FF), size: 18),
                  SizedBox(width: 8),
                  Text(
                    "Vendor is available Sat-Sun only",
                    style: TextStyle(color: Colors.black54, fontSize: 13),
                  ),
                ],
              ),
            ),

            TableCalendar(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              onDaySelected: (selectedDay, focusedDay) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                });
              },
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              calendarStyle: CalendarStyle(
                selectedDecoration: BoxDecoration(
                  color: Color(0xFF7B61FF),
                  shape: BoxShape.circle,
                ),
                todayDecoration: BoxDecoration(
                  color: Color(0xFF7B61FF).withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                defaultTextStyle: TextStyle(color: Colors.black),
                weekendTextStyle: TextStyle(color: Colors.redAccent),
              ),
            ),

            Row(
              children: [
                _buildLegend(Color(0xFF7B61FF), "Available"),
                SizedBox(width: 20),
                _buildLegend(Colors.redAccent, "Fully Booked"),
              ],
            ),

            SizedBox(height: 25),
            Text(
              "Time",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),

            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.8,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: timeSlots.length,
              itemBuilder: (context, index) {
                String time = timeSlots[index];
                bool isSelected = _selectedTime == time;
                bool isBooked = bookedSlots.contains(time);

                return GestureDetector(
                  onTap: isBooked
                      ? null
                      : () => setState(() => _selectedTime = time),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Color(0xFF7B61FF)
                          : (isBooked ? Color(0xFFFFEBEE) : Color(0xFFF1EFFF)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      time.split(' ')[0],
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : (isBooked ? Colors.red[200] : Color(0xFF7B61FF)),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: 30),

            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(
                      child: _buildInfoItem(
                        Icons.calendar_today_outlined,
                        "Date",
                        DateFormat('dd MMM yyyy').format(_selectedDay!),
                      ),
                    ),
                    VerticalDivider(color: Colors.grey.shade300, thickness: 1),
                    Expanded(
                      child: _buildInfoItem(
                        Icons.access_time,
                        "Time",
                        _selectedTime,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            PrimaryButton(
              title: "Continue",
              onTap: () {
                Navigator.pushReplacementNamed(
                  context,
                  RouteName.eventPlannerBookingScreen,
                );
              },
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLegend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: 6),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.black54)),
      ],
    );
  }

  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: Colors.grey),
            SizedBox(width: 6),
            Text(label, style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
        SizedBox(height: 4),
        Padding(
          padding: EdgeInsets.only(left: 20),
          child: Text(
            value,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ),
      ],
    );
  }
}

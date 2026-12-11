import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class TakvimPage extends StatefulWidget {
  @override
  _TakvimPageState createState() => _TakvimPageState();
}

class _TakvimPageState extends State<TakvimPage> {
  // Takvimdeki seçili tarih
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Takvim' ,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.indigo ,
      ),
      body: Column(
        children: [
          // Takvim Widget'ı
          TableCalendar(
            firstDay: DateTime(2000),
            lastDay: DateTime(2050),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
          ),

          SizedBox(height: 20),

        ],
      ),
    );
  }
}


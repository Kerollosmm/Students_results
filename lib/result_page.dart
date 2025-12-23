import 'package:dio/dio.dart';
import 'package:excel/excel.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({super.key, required this.studentID, required this.selectedOption});
  final String studentID;
  final String selectedOption;

  @override
  ResultPageState createState() => ResultPageState();
}

class ResultPageState extends State<ResultPage> {
  List results = [];
  String studentName = "";
  Map<String, dynamic>? studentData = {};
  bool isLoading = true;
  bool isFound = false;
  final List<int> groupSizes1 = [3, 6, 6, 6, 6, 3, 4];
  final List<int> groupSizes2 = [2, 4, 4, 4, 4, 4];
  List<int> myGroupSizes = [];


  Future<void> _fetchGrades(String studentID, String selectedOption) async {
    final dio = Dio();

    final storageRef = FirebaseStorage.instance.ref().child('result_3.xlsx');
    final url = await storageRef.getDownloadURL();
    final response = await dio.get(
      url,
      options: Options(responseType: ResponseType.bytes),  // Important: Get response as bytes
    );

    if (response.statusCode == 200) {
      var bytes = response.data;  // No need to decode, as this is already byte data
      var excel = Excel.decodeBytes(bytes); // Decode bytes directly
      Sheet? sheet;
      if(selectedOption == "إعدادي وثانوي") {
         sheet = excel.tables['Sheet1']; // Access the first sheet by name
        myGroupSizes = groupSizes1;
      } else {
        sheet = excel.tables["Sheet2"];
        myGroupSizes = groupSizes2;
        }
      if (sheet != null) {
        List<List<dynamic>> rows = sheet.rows;

        if (rows.isNotEmpty) {
          // Extract headers from the first row
          List<String> headers = sheet.rows[0].map((header) => header?.value.toString() ?? "").toList();
          List columnData = sheet.rows.map((row) => row[1]?.value.toString().trim()).toList();

          // Find the index of the student ID in the column
          int rowIndex = columnData.indexOf(studentID.trim());

          if (rowIndex != -1) {
            setState(() {
              studentData = {
                for (int j = 0; j < headers.length; j++) headers[j]: sheet!.rows[rowIndex][j]?.value.toString()
              };
              isFound = true;
            });
          } else {
            // If student ID is not found
            setState(() {
              isFound = false;
            });
          }
        }
      }
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _fetchGrades(widget.studentID, widget.selectedOption);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width; // Fix: Use `of` method
    return Scaffold(
      appBar: AppBar(title: const Center(child: Text("نتيجة إعداد خدام"))),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : isFound
          ? ListView.builder(
        itemCount: studentData?.length ?? 0,
        itemBuilder: (context, index) {
          final entry = studentData?.entries.elementAt(index);
          final backgroundColor = index.isEven ? Colors.amber : Colors.blue[200];

          // Calculate the total entries for groups before the current index
          int totalEntries = 0;
          bool shouldAddSpace = false;

          // Loop through the group sizes and check if we should add space
          for (int size in myGroupSizes) {
            totalEntries += size;
            if (index + 1 == totalEntries) {
              shouldAddSpace = true;
              break;
            }
          }

          return Column(
            children: [
              Directionality(
                textDirection: TextDirection.rtl,
                child: Container(
                  alignment: Alignment.centerRight,
                  color: backgroundColor,
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Text(
                          entry?.key ?? "",  // Arabic text
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Directionality(
                          textDirection: TextDirection.ltr,  // Ensure numbers stay LTR
                          child: Text(
                            entry?.value.toString() ?? "",  // Numeric value
                            textAlign: TextAlign.right,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (shouldAddSpace) const SizedBox(height: 50.0),  // Space between groups
            ],
          );
        },
      )
          : const Center(child: Text("خطأ في رقم الكارنيه")),
    );
  }
}

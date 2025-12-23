class Result{
  String studentName;
  String studentID;
  Map<String, int> grades;
  String semesterName;
  String year;

  Result({required this.studentName, required this.studentID, required this.grades, required this.semesterName, required this.year});

  Map<String, dynamic> toMap() {
    return {
      'studentName': studentName,
      'studentID': studentID,
      'grades': grades,
      'semesterName': semesterName,
      'year': year,
    };
  }

  factory Result.fromMap(Map<String, dynamic> map) {
    return Result(
      studentName: map['studentName'] as String,
      studentID: map['studentID'] as String,
      grades: map['grades'] as Map<String, int>,
      semesterName: map['semesterName'] as String,
      year: map['year'] as String,
    );
  }
}
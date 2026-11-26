class GradeCalculator {
  String getLetterGrade(double percentage) {
    if (percentage >= 90) {
      return 'A';
    } else if (percentage >= 80) {
      return 'B';
    } else if (percentage >= 70) {
      return 'C';
    } else if (percentage >= 60) {
      return 'D';
    } else {
      return 'F';
    }
  }

  bool isPassing(double percentage) {
    return percentage >= 60.0;
  }

  double calculateAverage(List<double> grades) {
    if (grades.isEmpty) {
      return 0.0; 
    }

    double sum = 0.0;
    for (final grade in grades) {
      sum += grade;
    }
    return sum / grades.length;
  }
}
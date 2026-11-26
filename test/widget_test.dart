import 'package:calculater/grade_calculater.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('testGetLetterGradeA', () {
    GradeCalculator calc = GradeCalculator();
    String result = calc.getLetterGrade(100);
    expect(result, 'A');
  });

  test('testGrade B', () {
    GradeCalculator calc = GradeCalculator();
    String result = calc.getLetterGrade(82);
    expect(result, 'B');
  });

  test('testGrade F', () {
    GradeCalculator calc = GradeCalculator();
    String result = calc.getLetterGrade(0);
    expect(result, 'F');
  });

  test('testIsPassingTrue', () {
    GradeCalculator calc = GradeCalculator();
    bool result = calc.isPassing(79);
    expect(result, true);
  });

  test('testIsPassingBoundary60', () {
    GradeCalculator calc = GradeCalculator();
    bool result = calc.isPassing(60);
    expect(result, true);
  });

  test('testIsPassingFalse', () {
    GradeCalculator calc = GradeCalculator();
    bool result = calc.isPassing(40);
    expect(result, false);
  });

  test('testCalculateAverageNormal', () {
    GradeCalculator calc = GradeCalculator();
    List<double> grades = [80.0, 90.0, 100.0];
    double result = calc.calculateAverage(grades);
    expect(result, 90.0);
  });

  test('testCalculateAverageEmptyList', () {
    GradeCalculator calc = GradeCalculator();
    List<double> emptyGrades = [];
    double result = calc.calculateAverage(emptyGrades);
    expect(result, 0.0);
  });
}

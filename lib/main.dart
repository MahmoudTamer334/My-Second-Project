//import 'dart:io';
//this is a simple dart program to manage student grades using maps and lists.
//It includes functions to calculate average grades, determine pass/fail status, and find highest/lowest averages.
//The program demonstrates the use of maps, lists, loops, and functions in Dart.

void main()
{
    Map<String, List<int>> studentGrades = {
    "Ali" : [80,70,60],
    "Mona" : [90,100,95],
    "Omar" : [50,60,70],
    "Sara" : [40,30,20]
    };

    String student = "Mona";
    double avg = calculateAverage(student, studentGrades);
    print("Average grade of $student is $avg");

    for(String student in studentGrades.keys)
    {
        double avg = calculateAverage(student, studentGrades);
        print("Average grade of $student is $avg");
        if(avg >= 50)
        {
            print("$student has passed.");
        }
        else
        {
            print("$student has failed.");
        }
    }

    int countPassed = 0;
    int countFailed = 0;
    for(String student in studentGrades.keys)
    {
        double avg = calculateAverage(student, studentGrades);
        if(avg >= 50)
        {
            countPassed++;
        }
        else
        {
            countFailed++;
        }
    }
    print("Number of students passed: $countPassed");
    print("Number of students failed: $countFailed");

// Calculate overall average
    double totalAvg = 0.0;
    for(String student in studentGrades.keys)
    {
        double avg = calculateAverage(student, studentGrades);
        totalAvg += avg;
    }
    totalAvg = totalAvg / studentGrades.length;
    print("Overall average grade of the class is $totalAvg");

    // Find highest and lowest average
    double highestAvg = 0.0;
    double lowestAvg = 100.0;
    String topStudent = "";
    String bottomStudent = "";
    for(String student in studentGrades.keys)
    {
        double avg = calculateAverage(student, studentGrades);
        if(avg > highestAvg)
        {
            highestAvg = avg;
            topStudent = student;
        }
        if(avg < lowestAvg)
        {
            lowestAvg = avg;
            bottomStudent = student;
        }
    }
    print("Highest average is $highestAvg by $topStudent");
    print("Lowest average is $lowestAvg by $bottomStudent");
}

// Function to calculate average grade of a student
double calculateAverage( String student , Map<String, List<int>> studentGrades)
{
    if(studentGrades.containsKey(student))
    {
        List<int> grades = studentGrades[student]!;
        return average(grades);
    }
    else
    {
        print("Student not found");
        return 0.0;
    }
}

// Function to calculate average of a list of integers
double average(List<int> grades)
{
    int sum = 0;
    for(int grade in grades)
    {
        sum += grade;
    }
    return sum / grades.length;
}
// C++ is compiled: g++ main.cpp -o main, then ./main
#include <iostream>

int main() {
    int grades[3] = {85, 90, 80};
    int total = 0;

    for (int grade : grades) {
        total = total + grade;
    }

    int average = total / 3;
    std::cout << "C++" << std::endl;
    std::cout << "Sum: " << total << std::endl;
    std::cout << "Average: " << average << std::endl;

    if (average >= 50) {
        std::cout << "Result: Pass" << std::endl;
    } else {
        std::cout << "Result: Fail" << std::endl;
    }
    return 0;
}

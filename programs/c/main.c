// C is compiled: gcc main.c -o main, then ./main
#include <stdio.h>

int main(void) {
    int grades[3] = {85, 90, 80};
    int total = 0;

    for (int i = 0; i < 3; i++) {
        total = total + grades[i];
    }

    int average = total / 3;
    printf("C\n");
    printf("Sum: %d\n", total);
    printf("Average: %d\n", average);

    if (average >= 50) {
        printf("Result: Pass\n");
    } else {
        printf("Result: Fail\n");
    }
    return 0;
}

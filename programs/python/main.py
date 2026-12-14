# Python is interpreted: python3 main.py
grades = [85, 90, 80]

total = 0
for grade in grades:
    total = total + grade

average = total // len(grades)
print("Python")
print("Sum:", total)
print("Average:", average)

if average >= 50:
    print("Result: Pass")
else:
    print("Result: Fail")

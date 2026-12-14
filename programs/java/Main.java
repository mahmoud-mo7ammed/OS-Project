// Java is compiled to bytecode, then run by the JVM:
// javac Main.java, then java Main
public class Main {
    public static void main(String[] args) {
        int[] grades = {85, 90, 80};
        int total = 0;

        for (int grade : grades) {
            total = total + grade;
        }

        int average = total / grades.length;
        System.out.println("Java");
        System.out.println("Sum: " + total);
        System.out.println("Average: " + average);

        if (average >= 50) {
            System.out.println("Result: Pass");
        } else {
            System.out.println("Result: Fail");
        }
    }
}

public class NumberCalculator {

    private int number1;
    private int number2;

    public NumberCalculator(int a, int b) {
        number1 = a;
        number2 = b; // Richtlinie 2: Leerzeichen um "=" ergänzt
    }

    public static void main(String[] args) { // Richtlinie 3: "{" in dieselbe Zeile wie der Methodenkopf verschoben
        int a = 5; // Richtlinie 2: Leerzeichen um "=" ergänzt
        int b = 10; // Richtlinie 1: Variable "B" zu "b" (small camelCase); Richtlinie 2: Leerzeichen um "="
        int sumOfNumbers = a + b; // Richtlinie 1: "sumofNumbers" zu "sumOfNumbers"; Richtlinie 2: Leerzeichen um "="; "B" zu "b"
        System.out.println("Summe: " + sumOfNumbers); // Richtlinie 1: Variablenname angepasst

        NumberCalculator calculator = new NumberCalculator(15, 20);
        calculator.calculateSum();
    }

    public void calculateSum() { // Richtlinie 3: "{" in dieselbe Zeile wie der Methodenkopf verschoben
        int result = number1 + number2; // Richtlinie 2: Leerzeichen um "=" ergänzt
        System.out.println("Result: " + result); // Richtlinie 2: Leerzeichen um "+" ergänzt
    }
}
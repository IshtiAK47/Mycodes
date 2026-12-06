public class StaticVariable {
    static int staticVar = 02;

    public void display() {
        System.out.println("Static Variable: " + staticVar);
    }

    public static void main(String[] args) {
        StaticVariable example = new StaticVariable();
        example.display();
    }
}

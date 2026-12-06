public class LocalVariable {
    public void display() {
        int localVar = 02;
        System.out.println("Local Variable: " + localVar);
    }

    public static void main(String[] args) {
        LocalVariable example = new LocalVariable();
        example.display();
    }
}

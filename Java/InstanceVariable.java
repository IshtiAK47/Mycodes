public class InstanceVariable {
    int instanceVar = 20;

    public void display() {
        System.out.println("Instance Variable: " + instanceVar);
    }

    public static void main(String[] args) {
        InstanceVariable example = new InstanceVariable();
        example.display();
    }
}

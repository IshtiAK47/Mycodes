class A{
    X(){
    static int roll;
    String name;
    }
}
class B extends A{
    X(){}
    int marks;
    String Name;
}
}
class C extends B{
    int age;
    String address;
}
public class DemO {
    public static void main(String[] args) {
        C c = new C();
        c.roll = 2;
        c.name = "Ishtiak";
        c.marks = 100;
        c.Name = "Java";
        c.age = 19;
        c.address = "Chandpur";
        System.out.println("Roll No: " + c.roll);
        System.out.println("Name: " + c.name);
        System.out.println("Marks: " + c.marks);
        System.out.println("Course Name: " + c.Name);
        System.out.println("Age: " + c.age);
        System.out.println("Address: " + c.address);
    }
    
}

class A {
    public void show() {
        System.out.println("Class A");
    }
}

class B {
    public void show() {
        System.out.println("Class B");
    }
}

class C {
    public void show() {
        System.out.println("Class C");
    }
}

public class Code2 {
    public static void main(String[] args) {
        A a = new A();
        B b = new B();
        C c = new C();
        
        a.show();
        b.show();
        c.show();
    }
}

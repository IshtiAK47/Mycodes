class A {
    public A() {
        System.out.println("Constructor of A");
    }
    
    public void show() {
        System.out.println("Showing A");
    }
}

class B {
    public B() {
        System.out.println("Constructor of B");
    }
    
    public void show() {
        System.out.println("Displaying B");
    }
}

class C {
    public C() {
        System.out.println("Constructor of C");
    }
    
    public void show() {
        System.out.println("Presenting C");
    }
}

public class Main {
    public static void main(String[] args) {
        A a = new A();
        B b = new B();
        C c = new C();
        
        a.show();
        b.show();
        c.show();
    }
}

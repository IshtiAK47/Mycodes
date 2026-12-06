class A{
    void Sum(int a,int b){
        return a+b;
    }
    void Sum(int a,int b,int c){
        return a+b+c;
    }
    void Sum(int a,int b){
        return a*b;
    }
}



public class Overloading {
    A a=new A();
    System.out.println("The Limit" + a.sum(a:5,b:4));
    System.out.println("The limit"+ a.sum(a:5,b:4,c:6));
    
}

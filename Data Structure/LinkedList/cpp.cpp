#include <iostream>
using namespace std;

void divide(int a, int b) {
    if (b == 0)
        throw "Division by zero error!";  // Throwing an exception
    else
        cout << "Result: " << a / b << endl;
}

int main() {
    try {
        divide(10, 0);  // Will cause an exception
    }
    catch (const char* msg) {  // Catching the exception
        cout << "Exception Caught: " << msg << endl;
    }
    return 0;
}

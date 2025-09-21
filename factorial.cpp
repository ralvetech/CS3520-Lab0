#include <iostream>
using namespace std;

int main() {
    int n;
    cout << "Enter a positive integer: ";
    cin >> n;

    if (n < 0) {
        cout << "Error: Please enter a non-negative integer." << endl;
        return 0;
    }

    long long fact = 1;
    for (int i = 1; i <= n; i++) {
        fact *= i;
    }

    cout << "The factorial is: " << fact << endl;
    return 0;
}

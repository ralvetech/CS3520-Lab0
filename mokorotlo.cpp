#include <iostream>
using namespace std;

int main() {
    int n;
    cout << "Enter triangle height: ";
    cin >> n;

    if (n <= 0 || n > 64) {
        cout << "Error: n must be between 1 and 64" << endl;
        return 0;
    }

    for (int i = 1; i <= n; i++) {
        for (int j = 0; j < n - i; j++) {
            cout << " ";
        }
        for (int k = 0; k < 2 * i - 1; k++) {
            cout << "*";
        }
        cout << endl;
    }

    return 0;
}

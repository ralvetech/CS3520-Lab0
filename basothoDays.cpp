#include <iostream>
using namespace std;

int main() {
    int day;
    cout << "Enter day number (1-7): ";
    cin >> day;

    switch (day) {
        case 1: cout << "Sontaha" << endl; break;    // Sunday
        case 2: cout << "Mantaha" << endl; break;    // Monday
        case 3: cout << "Labobedi" << endl; break;   // Tuesday
        case 4: cout << "Laboraro" << endl; break;   // Wednesday
        case 5: cout << "Labone" << endl; break;     // Thursday
        case 6: cout << "Labohlano" << endl; break;  // Friday
        case 7: cout << "Moqebelo" << endl; break;   // Saturday
        default: cout << "Error: enter 1..7" << endl; break;
    }

    return 0;
}

#include <iostream>

using namespace std;

bool checkIfExist(int arr[], int n) {
    for (int* i = arr; i < arr + n; ++i) {
        for (int* j = arr; j < arr + n; ++j) {
            if (i != j && *i == 2 * *j) {
                return true;
            }
        }
    }
    return false;
}

int main() {
    int n;
    cin >> n;

    int* arr = new int[n];
    for (int i = 0; i < n; ++i) {
        cin >> arr[i];
    }

    cout << (checkIfExist(arr, n) ? "true" : "false") << "\n";

    delete[] arr;
    return 0;
}

#include <iostream>

using namespace std;

extern "C" int asm_add();

int main()
{
    cout << asm_add() << endl;
    return 0;
}
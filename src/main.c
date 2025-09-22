#include <msp430.h>

int main()
{
    int counter = 0;

    for(int i=0; i<100; i++)
    {
        counter++;
    }

    while(1);
}
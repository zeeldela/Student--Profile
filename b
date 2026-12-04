  //Name: Zeel Dela
   Roll: IT 141
   Batch: F3
   Sem: 1

#include <stdio.h>

int main()
{
    int a[3][3], b[3][3], c[3][3] = {0};
    int *p1 = &a[0][0];
    int *p2 = &b[0][0];
    int *p3 = &c[0][0];
    int i, j, k;

    printf("Enter first 3x3 matrix:\n");
    for (i = 0; i < 9; i++)
        scanf("%d", p1 + i);

    printf("Enter second 3x3 matrix:\n");
    for (i = 0; i < 9; i++)
        scanf("%d", p2 + i);

    for (i = 0; i < 3; i++)
    {
        for (j = 0; j < 3; j++)
        {
            for (k = 0; k < 3; k++)
            {
                *(p3 + i * 3 + j) +=
                    *(p1 + i * 3 + k) * *(p2 + k * 3 + j);
            }
        }
    }

    printf("Result matrix:\n");
    for (i = 0; i < 3; i++)
    {
        for (j = 0; j < 3; j++)
        {
            printf("%d ", *(p3 + i * 3 + j));
        }
        printf("\n");
    }

    return 0;
}
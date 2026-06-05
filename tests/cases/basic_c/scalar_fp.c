#include <stdio.h>

int main(void) {
  float a = 10.0f;
  float b = 3.0f;
  double d = 2.0;
  double e = 5.5;

  float sum = a + b;
  float diff = a - b;
  float prod = a * b;
  float quot = a / b;
  double widened = (double)diff;
  float narrowed = (float)(d * e);

  int result = 0;
  result += (int)sum;
  result += (int)prod;
  result += (int)quot;
  result += (int)(widened + (double)narrowed);
  result += (a > b) ? 100 : 0;
  result += (d < e) ? 200 : 0;

  printf("%d\n", result);
  return 0;
}

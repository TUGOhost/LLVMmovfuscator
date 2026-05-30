#include <stdio.h>
#include <stdlib.h>

int global_bias = 3;

int main(void) {
  int *items = (int *)malloc(sizeof(int) * 4);
  if (!items)
    return 11;

  for (int i = 0; i < 4; ++i)
    items[i] = i * i + global_bias;

  char text[6] = {'h', 'e', 'l', 'l', 'o', '\0'};
  int ch = getchar();
  int sum = 0;
  for (int *p = items; p != items + 4; ++p)
    sum += *p;

  printf("%s %c %d\n", text, ch, sum);
  free(items);
  return ch == 'Z' && sum == 26 ? 0 : 13;
}

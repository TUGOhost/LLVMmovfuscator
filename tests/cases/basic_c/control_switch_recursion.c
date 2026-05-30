#include <stdio.h>

static int fib(int n) {
  if (n < 2)
    return n;
  return fib(n - 1) + fib(n - 2);
}

static int classify(int x) {
  switch (x) {
  case 0:
    return 10;
  case 1:
  case 2:
    return 20 + x;
  case 7:
    return fib(7);
  default:
    return -x;
  }
}

int main(void) {
  int total = 0;
  for (int i = 0; i < 9; ++i) {
    if (i == 3)
      continue;
    if (i == 8)
      break;
    total += classify(i);
  }
  printf("%d\n", total);
  return total == 60 ? 0 : 9;
}

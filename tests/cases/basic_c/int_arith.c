#include <stdio.h>

static int mix_signed(int a, int b) {
  int q = a / b;
  int r = a % b;
  return q * 100 + r;
}

static unsigned mix_unsigned(unsigned a, unsigned b) {
  unsigned q = a / b;
  unsigned r = a % b;
  return q * 100u + r;
}

int main(void) {
  int values[] = {mix_signed(-99, 10), mix_signed(99, -10),
                  mix_signed(-100, -10)};
  unsigned u = mix_unsigned(0x80000000u, 3u);

  printf("%d %d %d %u\n", values[0], values[1], values[2], u);
  return values[0] == -909 && values[1] == -891 && values[2] == 1000 ? 0 : 7;
}

#include <stddef.h>
#include <stdio.h>

static unsigned checksum(const char *buf, size_t len) {
  const char *end = buf + len;
  unsigned acc = 0;
  for (const char *p = buf; p < end; ++p)
    acc = acc * 33u + (unsigned char)*p;
  return acc;
}

int main(void) {
  const char text[] = "abc";
  unsigned got = checksum(text, sizeof(text) - 1);
  printf("%u\n", got);
  return got == 108966u ? 0 : 17;
}

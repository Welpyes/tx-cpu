#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main() {
  while (1) {
    FILE *in = fopen("/proc/stat", "r");
    FILE *out = fopen("/data/local/tmp/stat", "w");
    if (!in || !out) return 1;

    char buf[4096];
    size_t n;
    while ((n = fread(buf, 1, sizeof(buf), in)) > 0)
      fwrite(buf, 1, n, out);

    fclose(in);
    fclose(out);
    sleep(1);
  }
}

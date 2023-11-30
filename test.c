#include <time.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <assert.h>

const size_t ALLOC_SIZE = 1 << 30;

int main() {
  int* base_ptr = (int*) malloc(ALLOC_SIZE);
  assert(base_ptr != NULL);

  struct timespec start;
  struct timespec end;
  int count = 0;
  int last = -2;
  int interval = 0;
  uint64_t time = 0;

  for (int j = 0; j < 2; j++) {
    for (int i = 0; i < ALLOC_SIZE / sizeof(int); i++) {
      *(base_ptr + i) = i;
    }
  }

  for (int i = 0; i < ALLOC_SIZE / sizeof(int); i++) {
    clock_gettime(CLOCK_MONOTONIC, &start);
    *(base_ptr + i) = i + 1;
    clock_gettime(CLOCK_MONOTONIC, &end);

    if (((int) (base_ptr + i + 6)) % 4096 == 0) {
      interval = end.tv_nsec - start.tv_nsec + 1e9 * (end.tv_sec - start.tv_sec);
      time += interval;
      if (interval > 2000) {
        printf("%d\n", interval);
      }
      count++;
    }
  }

  printf("%d, %ld\n", count, time);
  printf("TIME %ld ns\n", time / count);

  /**
  asm("movq %rbp, %r9");



  for (int i = 0; i < 1000; i++) {
    clock_gettime(CLOCK_MONOTONIC, &start);
    // asm("movl (%r9), %edx");
    clock_gettime(CLOCK_MONOTONIC, &end);
    time += end.tv_nsec - start.tv_nsec;
  }

  printf("TIME: %ld ns\n", time); 
  **/

  return 0;
}

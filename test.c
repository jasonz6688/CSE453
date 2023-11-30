#include <time.h>
#include <unistd.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <assert.h>

const size_t ALLOC_SIZE = 1 << 30;

int main() {
  int* base_ptr = (int*) malloc(ALLOC_SIZE);
  assert(base_ptr != NULL);
  int* base_ptr_2 = (int*) malloc(ALLOC_SIZE);
  assert(base_ptr != NULL);

  size_t PAGE_SIZE = getpagesize();
  printf("%ld\n", PAGE_SIZE);

  struct timespec start;
  struct timespec end;
  int count = 0;
  int interval = 0;
  uint64_t time = 0;

  for (int i = 0; i < ALLOC_SIZE / sizeof(int); i++) {
    *(base_ptr + i) = i;
    *(base_ptr_2 + i) = i;
  }

  int i = 0;
  if ((long) base_ptr % PAGE_SIZE) {
    i = (PAGE_SIZE - (long) base_ptr % PAGE_SIZE) / sizeof(int);
  }
  printf("%ld, %ld\n", (long) (base_ptr + i), (long) base_ptr);

  for (; i < ALLOC_SIZE / sizeof(int); i++) {
    clock_gettime(CLOCK_MONOTONIC, &start);
    *(base_ptr + i) = 0;
    clock_gettime(CLOCK_MONOTONIC, &end);

    // if (((int) (base_ptr + i)) % PAGE_SIZE == 0) {
      interval = end.tv_nsec - start.tv_nsec + 1e9 * (end.tv_sec - start.tv_sec);
      time += interval;
      count++;
    // }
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

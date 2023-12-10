#include <assert.h>
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <time.h>
#include <unistd.h>

#include <sys/mman.h>

#include "tlbmisscheck.h"

int check_TLB_miss_latency(int huge_page_enabled) {
  printf("CHECKING TLB MISS LATENCY!\n");
  uint8_t* base_ptr = (uint8_t*) malloc(ALLOC_SIZE);
  assert(base_ptr != NULL);
  madvise(base_ptr, ALLOC_SIZE, MADV_NOHUGEPAGE);

  size_t PAGE_SIZE;
  if (!huge_page_enabled) {
    PAGE_SIZE = getpagesize();
  }

  printf("PAGE SIZE: %ld\n", PAGE_SIZE);

  struct timespec start;
  struct timespec end;
  int64_t miss_time = 0;
  int64_t hit_time = 0;

  for (int i = 0; i < ALLOC_SIZE; i++) {
    *(base_ptr + i) = 0;
  }


  printf("STARTING TLB TIMING\n");

  int count = 0;
  for (int i = 0; i < ALLOC_SIZE; i += PAGE_SIZE) {
    clock_gettime(CLOCK_REALTIME, &start);
    count += (int) *(base_ptr + i);
    clock_gettime(CLOCK_REALTIME, &end);
    miss_time += end.tv_nsec - start.tv_nsec + 1e9 * (end.tv_sec - start.tv_sec);

    clock_gettime(CLOCK_REALTIME, &start);
    count += (int) *(base_ptr + i + PAGE_SIZE / 2 + 1);
    clock_gettime(CLOCK_REALTIME, &end);
    hit_time += end.tv_nsec - start.tv_nsec + 1e9 * (end.tv_sec - start.tv_sec);

    count++;
  }

  printf("MISS TIME AVG: %ld ns\n", miss_time / count);
  printf("HIT  TIME AVG: %ld ns\n", hit_time / count);
  printf("DIFF TIME AVG: %ld ns\n", (miss_time - hit_time) / count);


  return 0;
}

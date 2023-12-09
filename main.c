#include <stdio.h>

#include "hugepagecheck.h"
#include "tlbmisscheck.h"

int main() {
  int huge_page_enabled = check_huge_page_status();

  printf("\n\n");

  check_TLB_miss_latency(huge_page_enabled);

  return 0;
}

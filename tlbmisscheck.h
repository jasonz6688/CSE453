#ifndef TLB_MISS_CHECK
#define TLB_MISS_CHECK

#define ALLOC_SIZE (1 << 30)
#define HUGE_PAGE_SIZE (1 << 21)

int check_TLB_miss_latency(int huge_page_enabled);

#endif
